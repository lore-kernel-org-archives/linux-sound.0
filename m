Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687684;
	b=NLZ1SUOLGzuX5N4GzXGWvDvSPk3wiBH/BZlXZYUZ6ho0e0MO9FxdxoMGjvp0gu8vrVDW
	 QwcJCa1zlww2h6llTsBlFDR1cstYFu2UnBSwnretMLKB0Xlb7j3p7sGgNCK2gvpIaDrPe
	 /E7dh6BOVQYV/i28pbEI3GtGZz2LUSlS/Hkyh4K05FvDMpyCz6Jps4/gd1bdBcRgH74xK
	 K1zgei6VFk5SknVNAWvD6ib78cTW6DXP6uk2JAUYrheV0HE4WuVV7y9vSvvnT2tB4d2Pj
	 RVjlqgWAl6ZmgZguW7ahJ5LmjI9le5bidQqcy0P73z6M7ZtRFaFVSJEG+UHMpm+thJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F170jSJt56WciUW8HmFusGMNNQWBJ7uFtHfigNcTR1U=;
	b=rQpOCM1BAOLUqVqWNTjlECTfk8DnzN7gS1JynRYsxxy3aWZgU1O4FISD3Ol5TD+bGe2D
	 7nJYMwYiTKqwsBIigxCrSjZwTqgCThZZ7d3srokMabI9sTV05HoLE5ChRWQacEPgSHXKn
	 unaLoYkoBnkdAH/LLwtUG3geZgmS5KYmwUOQJ0IzrEv5oxo10sRLJ90EZw2CyGksH2ARl
	 o88W30AEyhJSj9aIhADfGAmT0oPnGtxvnIpwqKzslME+UOJ9YQ1xKBFL7ZYtjl/Kq6Gp1
	 /fm76hlAwzluaMnz86Y0jze8W+j0pAOxpz5n4AsGpZmcqMgl7xbBgaoKcoeP6MtTqVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j56AeN+g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D89606A32F;
	Sat, 19 Dec 2026 13:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j56AeN+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488471F000D9;
	Sat, 19 Dec 2026 13:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687684;
	bh=F170jSJt56WciUW8HmFusGMNNQWBJ7uFtHfigNcTR1U=;
	h=From:To:Cc:Subject:Date;
	b=j56AeN+g5CdsakB0dncjshfwdnlYFO9mdhZAgDREwnLhUCaS/xyKzq4ePdrPjpbm4
	 LIKhiNE5LMsERqEHAqtoVG5CG9CxAb47Xp3Grr0mvSHE8nDGCyqFv10OIH6yqA6kg6
	 n8AWGk1ylVomikgTSyttR75EEyY7zw4tywoiwNjktxf6yK8XRi1iXd6xX6IxnLkmY6
	 WnJS2a49yKAK5ayL9RkoeT0bvEAbGe9d/I2VYPhkCGqrJgJuV7aWea3pixcaj7WHTC
	 kjz+Ud4tIOxVswjNvV+ZL1VP+Ba/rUEPgXUqWti7yRYm02yUco9sAUQkKk6GZGKOpl
	 LmSjdQQXvaAzg==
From: Sasha Levin <sashal@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] ASoC: qcom: q6apm-dai: use a mutex for the compress stream lock
Date: Sat, 19 Dec 2026 08:41:22 -0500
Message-ID: <20261219134122.2789737-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

q6apm_compr_copy(), the write() path of the compress device, and
event_handler_compr(), which runs for every DATA_WRITE_DONE from the
DSP, call q6apm_write_async() under spin_lock_irqsave(&prtd->lock).
q6apm_write_async() allocates with GFP_KERNEL and takes the graph->lock
mutex, and on the last buffer of a drain event_handler_compr() also
calls audioreach_shared_memory_send_eos(), which allocates with
GFP_KERNEL. Compressed offload playback on AudioReach platforms can
therefore sleep with a spinlock held and interrupts disabled.

Every user of prtd->lock runs in process context: the compress ops are
called with the compress device mutex held, and event_handler_compr()
is called from the GPR receive workqueue. Turn the lock into a mutex,
which keeps each write and its counter update in one critical section,
and initialise it before q6apm_graph_open() installs the callback that
takes it, as the PCM open path does.

Found with slockdep.

Fixes: 88b60bf047fd ("ASoC: q6dsp: q6apm-dai: Add open/free compress DAI callbacks")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e2..3c97705087eb0 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -97,7 +97,7 @@ struct q6apm_dai_rtd {
 	bool next_track;
 	enum stream_state state;
 	struct q6apm_graph *graph;
-	spinlock_t lock;
+	struct mutex lock; /* protects the compress byte counters */
 	bool notify_on_drain;
 };
 
@@ -284,7 +284,7 @@ static void event_handler_compr(uint32_t opcode, uint32_t token,
 	uint32_t bytes_written, bytes_to_write;
 	bool is_last_buffer = false;
 
-	guard(spinlock_irqsave)(&prtd->lock);
+	guard(mutex)(&prtd->lock);
 	switch (opcode) {
 	case APM_CLIENT_EVENT_CMD_EOS_DONE:
 		if (prtd->notify_on_drain) {
@@ -636,7 +636,7 @@ static int q6apm_dai_open(struct snd_soc_component *component,
 	if (prtd == NULL)
 		return -ENOMEM;
 
-	spin_lock_init(&prtd->lock);
+	mutex_init(&prtd->lock);
 	prtd->dev = dev;
 	prtd->substream = substream;
 	prtd->graph = q6apm_graph_open(dev, event_handler, prtd, graph_id, substream->stream);
@@ -961,6 +961,7 @@ static int q6apm_dai_compr_open(struct snd_soc_component *component,
 	if (prtd == NULL)
 		return -ENOMEM;
 
+	mutex_init(&prtd->lock);
 	prtd->cstream = stream;
 	prtd->graph = q6apm_graph_open(dev, event_handler_compr, prtd, graph_id,
 					SNDRV_PCM_STREAM_PLAYBACK);
@@ -994,7 +995,6 @@ static int q6apm_dai_compr_open(struct snd_soc_component *component,
 		prtd->phys = prtd->dma_buffer.addr | (pdata->sid << 32);
 
 	snd_compr_set_runtime_buffer(stream, &prtd->dma_buffer);
-	spin_lock_init(&prtd->lock);
 
 	q6apm_enable_compress_module(dev, prtd->graph, true);
 	return 0;
@@ -1071,7 +1071,7 @@ static int q6apm_dai_compr_pointer(struct snd_soc_component *component,
 	struct q6apm_dai_rtd *prtd = runtime->private_data;
 	uint64_t temp_copied_total;
 
-	guard(spinlock_irqsave)(&prtd->lock);
+	guard(mutex)(&prtd->lock);
 	tstamp->copied_total = prtd->copied_total;
 	temp_copied_total = tstamp->copied_total;
 	tstamp->byte_offset = do_div(temp_copied_total, prtd->pcm_size);
@@ -1118,7 +1118,7 @@ static int q6apm_dai_compr_ack(struct snd_soc_component *component, struct snd_c
 	struct snd_compr_runtime *runtime = stream->runtime;
 	struct q6apm_dai_rtd *prtd = runtime->private_data;
 
-	guard(spinlock_irqsave)(&prtd->lock);
+	guard(mutex)(&prtd->lock);
 	prtd->bytes_received += count;
 
 	return count;
@@ -1283,7 +1283,7 @@ static int q6apm_compr_copy(struct snd_soc_component *component,
 			return -EFAULT;
 	}
 
-	guard(spinlock_irqsave)(&prtd->lock);
+	guard(mutex)(&prtd->lock);
 	bytes_in_flight = prtd->bytes_received - prtd->copied_total;
 
 	if (prtd->next_track) {
-- 
2.53.0

