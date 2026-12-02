Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180841;
	b=PwuRyJfi9yIPF6nSWm9NONYQ+jwJvhvb9uXwLdkY+Vc++tGcuDSh5zuKAc3fPvHjzXnx
	 Ytwl8CmPaEQ3gA6QuyEaeokTJ9uS5wbDIn8iHaEfc+gQ5AiAa1WxOzmwVClk8+4eV1CU8
	 x36zJkDr34dFBnh7Tk0ZbFAq8fBCpVJ9EHD8TMuKEUlTQ7CScaTQAguSCleCn8/ycddYD
	 CedzVoZXsUUxKfvbUKbpAsiHv6nMKhgAAyaYCkYs8bcsQyT4pX1/zwrZImKLoVz1ROl+F
	 npml6/M+wA4CvOLfRcb1mJi2CT/jgxgJuGsYlby+gSyZyHD9KEjP5fqXY0v0l1bit2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180841;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3n0L/PQZxgqnY9cTUa87QHOA1EAylqpnmgyJXCwrOlw=;
	b=kTiSAJ4eu63zIB6W3cgNIxmzeDbvk0W2gDmE6o9dB6jNc/2uKBo7yX5XU4pqonO+eoPp
	 4Z6Wu3ML2L0rRsyWvqYZfbWXmqORHXSNqIXjlUXGB6pEs3w8lRMQbM1BHUS92eEylcQZm
	 aSAnWp1eqed2xUoHpFNZNxv+6BqfRAiGNOV6qPzHKGIzJzF6kliwDEP32839zuyzcNBTn
	 Y+/GpB0sdkB/eCZYDB8pDm5a9jWvapKm3vyKcxbHXHQ3+QvdwJebsAEkl5ktMLDk5MXgR
	 SJSYkcuwrL67q0b9fvwbIyz07U7dHF7vkJ1VPFSVb+ujbhaIWapptBo/oyonHLjguxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A821B606A31A;
	Wed,  2 Dec 2026 03:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A821B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBGjc5hiw9rnV44AA--.34092S2;
	Wed, 02 Dec 2026 11:07:13 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wA32zwhiw9rhI04AA--.32988S4;
	Wed, 02 Dec 2026 11:07:12 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: pcm: free struct snd_pcm only after the last open file is closed
Date: Tue, 02 Dec 2026 10:32:00 +0800
Message-ID: <20261202103200.3-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMBGjc5hiw9rnV44AA--.34092S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAFy8GF4fCrW3Zw15uw4UArb_yoWrJry5pF
	WDJa4rKry7JFyIqr43J3WDur13tw4Sk3Z5K342k3sYkr1SkryFqFWjyFy8uFn5Crykur13
	uFZYk34UGws8JaUanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBvb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I8C
	rVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxVW8Jr0_Cr1UMcIj6x8ErcxFaV
	Av8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaV
	Av8VW8uFyUJr1UMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bxrWwUUUUU=
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

When a sub-driver removes its pcm from a live card with
snd_device_free(), snd_pcm_dev_disconnect() does not wait for open
files and snd_pcm_free() immediately kfrees every substream and
struct snd_pcm itself.  Open files keep pcm_file->substream and
substream->pcm pointing at the freed memory, so an in-flight ioctl
dereferences it and the delayed close() runs snd_pcm_release() on it,
ending in snd_pcm_release_substream() -> substream->ops->close.

Give struct snd_pcm a kref: the card device entry holds the initial
reference (dropped by snd_pcm_free()), snd_pcm_attach_substream()
takes one per open and the tail of snd_pcm_release() (and the open
failure path) drops it.  The whole free body moves behind the kref
release, so a concurrent snd_device_free() can no longer free a pcm
that still has open files.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 include/sound/pcm.h | 1 +
 sound/core/pcm.c | 17 +++++++++++++----
 sound/core/pcm_native.c | 2 ++
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 1cf511f8d880ea53e9309721ea7efaa625304b22..65cae3349d374bce0cf2d5269796c879753023af 100644
@@ -541,6 +541,7 @@
 	char id[64];
 	char name[80];
 	struct snd_pcm_str streams[2];
+	struct kref ref; /* freed once the device entry and all files are gone */
 	struct mutex open_mutex;
 	wait_queue_head_t open_wait;
 	void *private_data;
diff --git a/sound/core/pcm.c b/sound/core/pcm.c
index 6c8274414c226543e8044c348e90388e038beb05..c59c5e2fa34fa949e579021d2ffcf5ecb51be3f6 100644
@@ -723,6 +723,7 @@
 	pcm->card = card;
 	pcm->device = device;
 	pcm->internal = internal;
+	kref_init(&pcm->ref);
 	mutex_init(&pcm->open_mutex);
 	init_waitqueue_head(&pcm->open_wait);
 	INIT_LIST_HEAD(&pcm->list);
@@ -857,10 +858,10 @@ static void snd_pcm_free_stream(struct snd_pcm_str * pstr)
 #define pcm_call_notify(pcm, call) do {} while (0)
 #endif
 
-static int snd_pcm_free(struct snd_pcm *pcm)
-{
-	if (!pcm)
-		return 0;
+static void snd_pcm_free_up(struct kref *ref)
+{
+	struct snd_pcm *pcm = container_of(ref, struct snd_pcm, ref);
+
 	if (!pcm->internal) {
 		scoped_guard(mutex, &register_mutex)
 			pcm_call_notify(pcm, n_unregister);
@@ -871,6 +872,13 @@ static int snd_pcm_free(struct snd_pcm *pcm)
 	snd_pcm_free_stream(&pcm->streams[SNDRV_PCM_STREAM_PLAYBACK]);
 	snd_pcm_free_stream(&pcm->streams[SNDRV_PCM_STREAM_CAPTURE]);
 	kfree(pcm);
+}
+
+static int snd_pcm_free(struct snd_pcm *pcm)
+{
+	if (!pcm)
+		return 0;
+	kref_put(&pcm->ref, snd_pcm_free_up);
 	return 0;
 }
 
@@ -981,6 +989,7 @@ static int snd_pcm_dev_free(struct snd_device *device)
 	substream->f_flags = file->f_flags;
 	substream->pid = get_pid(task_pid(current));
 	pstr->substream_opened++;
+	kref_get(&pcm->ref);
 	*rsubstream = substream;
 #ifdef CONFIG_SND_PCM_XRUN_DEBUG
 	substream->xrun_counter = 0;
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 897975e43a9bd634fb11e2a086378a4142a90f64..4fef3020328fb706a4e2328ea4ad6b7df4e0e7f0 100644
@@ -3037,6 +3037,7 @@
 
       __error:
 	module_put(pcm->card->module);
+	kref_put(&pcm->ref, snd_pcm_free_up);
       __error2:
       	snd_card_file_remove(pcm->card, file);
       __error1:
@@ -3065,6 +3066,7 @@ static int snd_pcm_release(struct inode *inode, struct file *file)
 	wake_up(&pcm->open_wait);
 	module_put(pcm->card->module);
 	snd_card_file_remove(pcm->card, file);
+	kref_put(&pcm->ref, snd_pcm_free_up);
 	return 0;
 }
 
-- 
2.43.0

