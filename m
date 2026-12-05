Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491195;
	b=STqgf6Mk6zRCxtnYo2lc7omEjyHtmvixNoqm7IncyHWcinigfsdNcwmKnGrD2dzXEZzZ
	 PLUSBMBAeg4MHY+ROIm82nqVokKkfCsyDucz92zT7eoo76BC56/Nu3KXAH2Z9RJ3njOuH
	 9XcKF9kiwr0ZfKl9Dvi9g1pbvAQwyVkfeQvkLg3Lgbk7NiMbBmP/NS853ch83+Wvoj6ji
	 eM3h8mc+2paRZREfFoNOGbf7qHuxEfP4jbGYKrmEs9GruG0wPBNhZRir5jC6W/Uhu/PHo
	 IPUxt6m69A1CNGPmC60C8Dmx2t7UNOmdlV9FBbrRL2VZhc1ActCItaoSFUsHfrqdi2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491195;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=r/hfmHtJgQ2zllEp8dp/vwwHr/NQG9/8JeiEgH8ECfs=;
	b=kIEkuMOVk2YjuyzkotZCju1AsqW9yJOBZDOGUQ0gg4IOdE/HUCSE8S9roF1vmfIsU06i
	 9UQtBZNk4WUtfdF2+Zi1RF9NyENMTZJiNWBWQUVCIhyKz+XbNDaA267U92vt+cbeWtMUP
	 JlRO9QNTQH2fHECb76t6mmoCYCLWmWuwB4om/3FZQCMtbUM8gGxfoMGJoxhNSZUE5nQBE
	 v0cN/1abzSsO33WK4rNEdpat09UWVh2+m6wA4lnZAfERhKElf/8MUIZMpoGssDUCb9Vtd
	 tM6sM7ceeX4L11jnx5iaAcRqVQmlIg6cp97BqMyWLMFmr8FjNkh5kHMUrPx7KMIaxew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00223606A31F;
	Sat,  5 Dec 2026 17:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00223606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=r/hfmHtJgQ
	2zllEp8dp/vwwHr/NQG9/8JeiEgH8ECfs=; b=MScNJlPOw0+qJ3ndVqXu8R3E05
	lZBnvBvn7kmu5chP0kHum+l4+QQYPQgO1Nw2Lsa4HSEcwuekIvY+JTBLQSfhLVNV
	Bo08hCw6DleuSJUi2Nw7BViRqElRb2B0mFD1WOdcviU17KWdFqd/W8i7CT8DAQz6
	1DiiNGvlwbr1/0u+8=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkC2u_6yRxRruoqUAg--.6715S2;
	Sun, 06 Dec 2026 01:19:47 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Daniel Mack <zonque@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] ALSA: caiaq: Serialize audio stream start and stop
Date: Sun,  6 Dec 2026 01:19:46 +0800
Message-Id: <20261205171946.8410-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkC2u_6yRxRruoqUAg--.6715S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCr4kWF4xCw17Jw1kJr48Xrb_yoWrAF13pF
	Z5Wayftry7JFn2v3yUGw1Ygr1jqwn2gayDJ342ga4rurn8GF9a9F1jkryjkr4fCrW8urZ0
	yrZYq34rXr43uF7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUk-eoUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUSD2sUK00KVwAAse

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
Changes in v2:
  - Rebase onto sound for-next; keep the caiaq MIDI lock and EP1
    mutex added since v7.3.5.

 sound/usb/caiaq/audio.c  | 8 +++++++-
 sound/usb/caiaq/device.c | 1 +
 sound/usb/caiaq/device.h | 1 +
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/sound/usb/caiaq/audio.c b/sound/usb/caiaq/audio.c
index c7d47f0833da..0af763c8b570 100644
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
 
@@ -858,6 +863,7 @@ void snd_usb_caiaq_audio_disconnect(struct snd_usb_caiaqdev *cdev)
 	struct device *dev = caiaqdev_to_dev(cdev);
 
 	dev_dbg(dev, "%s(%p)\n", __func__, cdev);
+	guard(mutex)(&cdev->stream_mutex);
 	stream_stop(cdev);
 }
 
diff --git a/sound/usb/caiaq/device.c b/sound/usb/caiaq/device.c
index d28465e916df..804df963b839 100644
--- a/sound/usb/caiaq/device.c
+++ b/sound/usb/caiaq/device.c
@@ -457,6 +457,7 @@ static int create_card(struct usb_device *usb_dev,
 	spin_lock_init(&cdev->spinlock);
 	spin_lock_init(&cdev->midi_lock);
 	mutex_init(&cdev->ep1_out_mutex);
+	mutex_init(&cdev->stream_mutex);
 
 	*cardp = card;
 	return 0;
diff --git a/sound/usb/caiaq/device.h b/sound/usb/caiaq/device.h
index 16f65e7867d1..9acdf7637166 100644
--- a/sound/usb/caiaq/device.h
+++ b/sound/usb/caiaq/device.h
@@ -79,6 +79,7 @@ struct snd_usb_caiaqdev {
 	struct caiaq_device_spec spec;
 	spinlock_t spinlock;	/* for PCM audio */
 	spinlock_t midi_lock;	/* midi_x_stream, midi_out_active */
+	struct mutex stream_mutex;	/* protects the audio stream state */
 	wait_queue_head_t ep1_wait_queue;
 	wait_queue_head_t prepare_wait_queue;
 	int spec_received, audio_parm_answer;
-- 
2.34.1

