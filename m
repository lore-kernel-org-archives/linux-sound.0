Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179418;
	b=Nf34k7ZvhaonnMf/Vs5NR/1vn4z2nmJZCZGTGi2w9YCH3aSs1XeOqcBslKriDxL1IU9d
	 5p6lP8Mq+8PerP77JiGjPTX3Mhm0Sz6pJDysOmltkRS+3Ez3Y9LZuvm3CNUPkcdPN5fo4
	 asdhckpGf88I5/HROgiuc8NKUKv7hcsDtWxFDDxMz8VicxKmQOMHY9+IxXSySe3t4LkDM
	 qc6k4UXSiiru5lBQtisShD73iDR9Qs9GJ1X+p+HsZLwNCbJ7ogeRCANwDmcYgDGSADVM/
	 +ZuyEDOg7B99KpHkV8Mfv7Eo1XEXxUgco0zXg66RRcF6Kw/mPcSa3viBPp/XvlVXPVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179418;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ExmStd7ubVszAvylgdek+XEfRNTw99gquKVKsSe59AA=;
	b=pQ2bdR99/pAUhXNKPVBCFr554ALXiTpY15ogMwyyt2Kb/h5bbBxJduS4GevC+Tk2Z0pa
	 Q1GgSwbcfNGuXlnzpwN9cmaZuLKG7HukbcYYYg3H84LV88Ark7wlNRSYdMX/DgYL27k8A
	 6zPe4cTG/OliRbY43N2bTGTr8/5Hr98vCax0CTNsnk6USYSWXr7Q0PXcB+D6rYHKMiZwx
	 DJLZz+Wqs3y8ZHXICS9zr4OFWIsaipsXnPfzVEmfC9IEuc5bKtrIZBLtZCVfvGKbOipXo
	 pF7+Sbu83ftzd8e5+QzWEko8vvQ/PKCHSoRQYGIwOvpJFIfRrgnbH8GjHsvTEZOowkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5613D606A325;
	Wed,  2 Dec 2026 02:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5613D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMDmLc_YhQ9r7jw4AA--.2549S2;
	Wed, 02 Dec 2026 10:43:36 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wDHsDbLhQ9rC2yMAA--.21218S3;
	Wed, 02 Dec 2026 10:43:28 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Cezary Rojewski <cezary.rojewski@intel.com>, Liam Girdwood <liam.r.girdwood@linux.intel.com>, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: intel: atom: SST: clear the compress drain callbacks
  on close and gate them on the stream status (uaf of snd_compr_stream)
Date: Wed, 02 Dec 2026 02:17:39 +0800
Message-ID: <20261202021739.1-1-xuhx@hust.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMDmLc_YhQ9r7jw4AA--.2549S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWFyDWFWDXFyxZF1kKrW5trb_yoW5Gw1Dp3
	yUW39Ygry7XFWYywsrta1fGFyrKFZYya15Gr13tayUAw15JrWFgas7trWUZFWUCrZ3ZryI
	qw47J3yrZFZ5Ca7anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUdYb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2jI8I6cxK6x804I0_JFv_Gryl8cAvFVAK0II2c7xJM28CjxkF64kEwV
	A0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x02
	67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2kKe7AKxVWUAVWUtwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY
	07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VACjcxG62k0Y48FwI
	0_Gr1j6F4UJwAv7VCjz48v1sIEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr1j6F4U
	JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc7
	CjxVAKzI0EY4vE52x082I5MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AG
	Y7Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73Uj
	IFyTuYvjxU9-J5DUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

sst_cdev_open() registers four callbacks into the persistent DSP
stream slot, but sst_cdev_close() clears only the compr_cb pair and
leaves drain_notify/drain_cb_param armed, and never clears the slot's
pipe_id.  process_fw_async_msg() dispatches IPC_IA_DRAIN_STREAM_MRFLD
purely on "pipe_id matches, drain_notify != NULL" with no status
check, so a drain completion that arrives after the close path has
run snd_compr_free() - which kfrees the runtime and the
snd_compr_file containing the cstream - is dispatched as
sst_drain_notify(cstream) -> snd_compr_drain_notify(), writing the
freed cstream->runtime->state and waking the freed runtime->sleep.
SST implements non-blocking drain, so "drain, then close while the
firmware is still draining" is a routine user sequence, and nothing
synchronizes the threaded IRQ on this path.

Clear all four callbacks plus pipe_id in sst_cdev_close() and drain
in-flight completions with synchronize_irq(ctx->irq_num) before
returning; gate the DRAIN branch on STREAM_RUNNING like the
PERIOD_ELAPSED branch already does.

Also reproduced on 7.4.0-rc5: 104 slab-use-after-free reports
(49 in sst_drain_notify itself) with a KASAN kernel; negative control
(callbacks never armed) clean.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---

 2 files changed, 8 insertions(+), 0 deletions(-)

diff --git a/sound/soc/intel/atom/sst/sst_drv_interface.c b/sound/soc/intel/atom/sst/sst_drv_interface.c
index 2646c46..d145ea9 100644
--- a/sound/soc/intel/atom/sst/sst_drv_interface.c
+++ b/sound/soc/intel/atom/sst/sst_drv_interface.c
@@ -214,6 +214,10 @@
 	retval = sst_free_stream(ctx, str_id);
 	stream->compr_cb_param = NULL;
 	stream->compr_cb = NULL;
+	stream->drain_cb_param = NULL;
+	stream->drain_notify = NULL;
+	stream->pipe_id = PIPE_RSVD;
+	synchronize_irq(ctx->irq_num);
 
 	if (retval)
 		dev_err(dev, "free stream returned err %d\n", retval);
diff --git a/sound/soc/intel/atom/sst/sst_ipc.c b/sound/soc/intel/atom/sst/sst_ipc.c
index 6c19ab6..e77eff0 100644
--- a/sound/soc/intel/atom/sst/sst_ipc.c
+++ b/sound/soc/intel/atom/sst/sst_ipc.c
@@ -283,6 +283,10 @@
 		str_id = get_stream_id_mrfld(sst_drv_ctx, pipe_id);
 		if (str_id > 0) {
 			stream = &sst_drv_ctx->streams[str_id];
+			/* Only a running stream can complete a drain; after close the
+			 * cstream the callback would touch is gone */
+			if (stream->status != STREAM_RUNNING)
+				break;
 			if (stream->drain_notify)
 				stream->drain_notify(stream->drain_cb_param);
 		}
-- 
2.43.0

