Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179414;
	b=A4+Zbi4Y2YUjHAzIqsxbxkoI8lkOupRkuvQf7Ic0Texu/aLrR3xzTmnM64g9DZ9t05PO
	 12UjkpU5A0y+Hru/dvSDLpa4vwm7aLKUSrp7ZoKwtMAkDFeBz7fEWFcuFlFXwhGmSxfgW
	 iEntNrq0D6rQ74ngsmrDzzIL6foSszbH6Q5vCiPSjLKniQyT5cR/HVooFz72irlaMb90g
	 CR7DLzPIxWOzsOz5yiFKXUMdUA73JxTp2c/QvJ3yqF03AI/7z6HoArflG8IVtZ3tLm4xG
	 r1tvZoL1J9QzC3D1cXsk3QENNsPOquff/BN/qEp/yXmtnB360NAHW5Fs1LfT1eLaq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179414;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=klZPeb2Bxuw5z7vf2WIw26+HLaKXpIqM27XsH/XG1Mg=;
	b=VaKNipCnZBwI87CRGxINHutxYCHQlXWiy6+WaUddS78P2yg5ktUaVgfDvbcDiaEiwkDf
	 6UOXCkAbiNJmNWh1gBTst36YK6rediqtHG8l4RNP88n+yZzuJ+Swx5goRBunPlr4tUfoB
	 cxhOXR4hbLol6kkssX3ew+dw7OjuYjOkPMVN6dKKZ1Ckuj9ApzR1htOWid4VE9508E/j7
	 TjB43rxbMmbauij6WjmSSnVijcZCelWKQclIhHxs96iUYq9nR4Y1wtakLRitanhq+tuuS
	 Lq13KffAUxScFtgCylOHBhIZALjjtd1+sXbMpNLFrZiJofQWj2QOJM4FHVgCADrQQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C1C0606A322;
	Wed,  2 Dec 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMAmDRDRhQ9rCZ8SAA--.29906S2;
	Wed, 02 Dec 2026 10:43:29 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wDHsDbLhQ9rC2yMAA--.21218S2;
	Wed, 02 Dec 2026 10:43:23 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Cezary Rojewski <cezary.rojewski@intel.com>, Liam Girdwood <liam.r.girdwood@linux.intel.com>, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: intel: atom: SST: sync the DSP threaded IRQ against
  the PCM close path (uaf of sst_runtime_stream and snd_pcm_runtime)
Date: Wed, 02 Dec 2026 02:16:39 +0800
Message-ID: <20261202021639.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMAmDRDRhQ9rCZ8SAA--.29906S2
Authentication-Results: app2; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWryUJw1xJrW3ZFy5KFWrAFb_yoW5ArWxp3
	ykWanYqr93WFWFg3yUta1fZFyUJanYkw4Ykr1rCw4UAayrXr4F9FyUJry8GFWkCrykZ34U
	XFWUJ3yrAF1rurDanT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUd0b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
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
	14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0x
	ZFpf9x07baHUgUUUUU=
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

The SST PCM close path frees the platform sst_runtime_stream
(sst_media_close()) and the snd_pcm_runtime
(snd_pcm_detach_substream()) without any barrier against the DSP
threaded IRQ handler.  process_fw_async_msg() gates the slot callback
only on STREAM_INIT, so a message processed while sst_free_stream()
has already switched the slot to STREAM_UN_INIT - but not yet cleared
period_elapsed/pcm_substream, which happens only after the
FREE_STREAM firmware round trip returns - still fires
sst_period_elapsed() on objects the close path frees right under it.
The suspend paths already use synchronize_irq(ctx->irq_num) for the
same purpose; the close path never does, and neither the component
.sync_stop nor card->sync_irq exists for this hardware.

Gate the PERIOD_ELAPSED handler on STREAM_RUNNING, drain the threaded
IRQ in sst_close_pcm_stream(), and clear
substream->runtime->private_data before kfree(stream).

Also reproduced on 7.4.0-rc5: 68 slab-use-after-free reports in
sst_period_elapsed()/sst_get_stream_status() with a KASAN kernel
(negative control clean).

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---

 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/sound/soc/intel/atom/sst-mfld-platform-pcm.c b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
index 8c0e4c1..b280132 100644
--- a/sound/soc/intel/atom/sst-mfld-platform-pcm.c
+++ b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
@@ -362,6 +362,7 @@
 	if (str_id)
 		stream->ops->close(sst->dev, str_id);
 	module_put(sst->dev->driver->owner);
+	substream->runtime->private_data = NULL;
 	kfree(stream);
 }
 
diff --git a/sound/soc/intel/atom/sst/sst_drv_interface.c b/sound/soc/intel/atom/sst/sst_drv_interface.c
index 2646c46..612f59c 100644
--- a/sound/soc/intel/atom/sst/sst_drv_interface.c
+++ b/sound/soc/intel/atom/sst/sst_drv_interface.c
@@ -443,6 +443,7 @@
 	stream->status = STREAM_UN_INIT;
 	stream->period_elapsed = NULL;
 	ctx->stream_cnt--;
+	synchronize_irq(ctx->irq_num);
 
 	if (retval)
 		dev_err(ctx->dev, "free stream returned err %d\n", retval);
diff --git a/sound/soc/intel/atom/sst/sst_ipc.c b/sound/soc/intel/atom/sst/sst_ipc.c
index 6c19ab6..77dff41 100644
--- a/sound/soc/intel/atom/sst/sst_ipc.c
+++ b/sound/soc/intel/atom/sst/sst_ipc.c
@@ -268,8 +268,9 @@
 				"Period elapsed rcvd for pipe id 0x%x\n",
 				pipe_id);
 			stream = &sst_drv_ctx->streams[str_id];
-			/* If stream is dropped, skip processing this message*/
-			if (stream->status == STREAM_INIT)
+			/* Only a running stream owns valid slot callbacks; STREAM_INIT
+			 * (dropped) and STREAM_UN_INIT (closed) must not fire them */
+			if (stream->status != STREAM_RUNNING)
 				break;
 			if (stream->period_elapsed)
 				stream->period_elapsed(stream->pcm_substream);
-- 
2.43.0

