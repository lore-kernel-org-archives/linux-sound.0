Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488891;
	b=JiHX+fBFCq7pp+aeULWHsuSGjPQG5A6PO4LCYj44+F7FkKLMXICpsfvPJ8lPHKEOtyW2
	 10PFNJkjJ8nc5iyRoG220dj0FhCVROVE4NdHEeUaYS9TPRMBCCYmZnTMOZ8Q1aY4Z1ym5
	 XKFyq5NpMXCegY+FW+uwwVFxLGcHX/nmz69mW3APQSuyFGIbtXzaD+6iNaVc5lts5sMmu
	 A8Nk847I8NAhHI8namraJfXkDL8ZgW06Bdus7VqxxJipXleGTXaJkuqLKT9m5XgZL9RKY
	 4WFWMEbE0XJ1sulK0+Dex1cR/wfFgYIXzN3TsXlHCsXJ7jCrABlv2gMcTYZ0c36W/Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488891;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qM3C2cSAL8jko8kVDtPrEL7Ol5HeLeJVzgXb2yz016Y=;
	b=A2JblckotNj+6WUbgafgpHn1HWesXjAZolBnJuBPgbl3mKvu0Xh5TDIhiPdSBcq5tFGV
	 N+z6J96BCM35OaQShds1/20tz9rSBWjdcj/hslDUVM2An6UaleH+e9Gp+DBk3kVFIYSR6
	 6NG0ApnFWga+9QFZSeAtUTHzv+OhgSBhBkPqsOAZPQ6CpWZ8KnFY2RS4y4GgoJX51WNwy
	 hkC9952blCFILwO3DxO4pbhHkW1XjE1i1RM5S3pbVDVXaHpdzJPjvUpfSoirLVW7QkiB4
	 UX3tvqsZsJAQaKQPetJleTJcPh2b4Fz7UrvJvT1T2J88frdkV2LouyVwtJariftTvXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3A2D606A31F;
	Sat,  5 Dec 2026 16:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=qM3C2cSAL8
	jko8kVDtPrEL7Ol5HeLeJVzgXb2yz016Y=; b=wjZk2WOYaOEYA42f6H0c9H4aJr
	wZ9W0snvsOHPLbhrQYmZR4nRSqItipeb66UR3TqeZGyv8PF3tYxdhx3Cm09wivei
	DmG3GD/TQifp1NRXdUQ2FfHx5qtpQmr+RpnQFVW36/9GRpmchikqk+aR5TKDsARU
	mymWkBj4tS3g86RP4=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkAWMfe1PhRrXf6UAg--.19498S2;
	Sun, 06 Dec 2026 00:41:26 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Daniel Mack <zonque@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] ALSA: caiaq: Serialize audio stream start and stop
Date: Sun,  6 Dec 2026 00:41:25 +0800
Message-Id: <20261205164125.3557-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BrQMCkAWMfe1PhRrXf6UAg--.19498S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCr4kWF4xCw17Jw1kJr48Xrb_yoWrAw18pF
	Z5WayftrW7JFn2v3yUGw1Ygr12qwn2gayDG342g34rur4rKF9a9F1Ykryjkw4fCrWkurWq
	yr4vq3yrWr43uF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUIBT5UUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUSD2sUK00HRwABsC

The caiaq PCM driver shares a single "streaming" flag and one set of
isochronous URBs among all substreams, but stream_start() and
stream_stop() are not serialized.  The PCM core allows prepare() to run
concurrently for the playback and capture substreams, and close() may
run concurrently as well.

stream_stop() clears cdev->streaming before it kills the URBs.  A
concurrent prepare() then sees streaming == 0 and starts submitting the
same URBs while they are still active or being killed.  This triggers
"URB ... submitted while active" in usb_submit_urb() and returns
-EBUSY, or -EPERM when the URB is being killed.

In addition, when stream_start() fails part-way, it only clears the
flag and leaves the already submitted URBs active.  The following
stream_stop() becomes a no-op, and the next prepare() resubmits the
still-active URBs, hitting the same warning.

Serialize the stream state machine with a mutex and stop the stream
when a submit fails, following the same pattern as the usb6fire
driver.

Fixes: 523f1dce3743 ("[ALSA] Add Native Instrument usb audio device support")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 sound/usb/caiaq/audio.c  | 8 +++++++-
 sound/usb/caiaq/device.c | 1 +
 sound/usb/caiaq/device.h | 3 +++
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/sound/usb/caiaq/audio.c b/sound/usb/caiaq/audio.c
index bb6280aa3533..fa1f592ae410 100644
--- a/sound/usb/caiaq/audio.c
+++ b/sound/usb/caiaq/audio.c
@@ -81,6 +81,8 @@ all_substreams_zero(struct snd_pcm_substream **subs)
 	return 1;
 }
 
+static void stream_stop(struct snd_usb_caiaqdev *cdev);
+
 static int stream_start(struct snd_usb_caiaqdev *cdev)
 {
 	int i, ret;
@@ -104,7 +106,7 @@ static int stream_start(struct snd_usb_caiaqdev *cdev)
 		if (ret) {
 			dev_err(dev, "unable to trigger read #%d! (ret %d)\n",
 				i, ret);
-			cdev->streaming = 0;
+			stream_stop(cdev);
 			return -EPIPE;
 		}
 	}
@@ -151,6 +153,7 @@ static int snd_usb_caiaq_substream_close(struct snd_pcm_substream *substream)
 	struct device *dev = caiaqdev_to_dev(cdev);
 
 	dev_dbg(dev, "%s(%p)\n", __func__, substream);
+	guard(mutex)(&cdev->stream_mutex);
 	if (all_substreams_zero(cdev->sub_playback) &&
 	    all_substreams_zero(cdev->sub_capture)) {
 		/* when the last client has stopped streaming,
@@ -215,6 +218,8 @@ static int snd_usb_caiaq_pcm_prepare(struct snd_pcm_substream *substream)
 		cdev->audio_in_buf_pos[index] = in_pos;
 	}
 
+	guard(mutex)(&cdev->stream_mutex);
+
 	if (cdev->streaming)
 		return 0;
 
@@ -846,6 +851,7 @@ void snd_usb_caiaq_audio_disconnect(struct snd_usb_caiaqdev *cdev)
 	struct device *dev = caiaqdev_to_dev(cdev);
 
 	dev_dbg(dev, "%s(%p)\n", __func__, cdev);
+	guard(mutex)(&cdev->stream_mutex);
 	stream_stop(cdev);
 }
 
diff --git a/sound/usb/caiaq/device.c b/sound/usb/caiaq/device.c
index f604846ec6e6..52d446af97a3 100644
--- a/sound/usb/caiaq/device.c
+++ b/sound/usb/caiaq/device.c
@@ -443,6 +443,7 @@ static int create_card(struct usb_device *usb_dev,
 	cdev->chip.usb_id = USB_ID(le16_to_cpu(usb_dev->descriptor.idVendor),
 				  le16_to_cpu(usb_dev->descriptor.idProduct));
 	spin_lock_init(&cdev->spinlock);
+	mutex_init(&cdev->stream_mutex);
 
 	*cardp = card;
 	return 0;
diff --git a/sound/usb/caiaq/device.h b/sound/usb/caiaq/device.h
index 1c6f34693fa8..9255eae23514 100644
--- a/sound/usb/caiaq/device.h
+++ b/sound/usb/caiaq/device.h
@@ -2,6 +2,8 @@
 #ifndef CAIAQ_DEVICE_H
 #define CAIAQ_DEVICE_H
 
+#include <linux/mutex.h>
+
 #include "../usbaudio.h"
 
 #define USB_VID_NATIVEINSTRUMENTS 0x17cc
@@ -72,6 +74,7 @@ struct snd_usb_caiaqdev {
 
 	struct caiaq_device_spec spec;
 	spinlock_t spinlock;
+	struct mutex stream_mutex;	/* protects the audio stream state */
 	wait_queue_head_t ep1_wait_queue;
 	wait_queue_head_t prepare_wait_queue;
 	int spec_received, audio_parm_answer;
-- 
2.34.1

