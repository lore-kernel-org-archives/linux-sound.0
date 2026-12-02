Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180805;
	b=CnQERv2iFE+wDxNbrVQVf9DREqaUOz5/VGQ+05m6JRR4bIB1w8xL9yAM1xbn46MnXhw1
	 C7cN/9ZC11K1isFMX2Q0vSfdmPNdMcRJJdXYym40wgi2DrIkkIhW+XB511xrRprqgj3NL
	 LIf/CyWpvXD97KkxoqYVWmsWIRxs6MxjYone9qwnWMuiLm6JPRFnQsMNt07C4Rk3yYB21
	 c1aYihgeu5K0RwA8ThEM7lRAHMm3rdyKFn/z/chRSLPOchWC0X0MxeH7QyEn01RxYinzu
	 GiF5nqtzrMWswjqYwHQx0FEHA3zf2Jk8rBHDqvXWMNoepZUP623rKCd5Xr5fMXmSI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180805;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7nqy+juRlc9XCZ9TbGB5N1e6fz1RxWddW2G29ulf/9s=;
	b=ImKZMyIPQEhsRlHwf7sX4FOTGE5mUI0jfuVidG//AdcGTHdSsmvfI2RsHvx99cV48TH5
	 cZSFBmuKn0MJQzNPiX6dr79EHGdh63TGXBP/kxd6MqcA+FVib8dyG8SW3aUDX3SL45k4v
	 blzqG3K8sdTF1NdX7lPPGA6cLuby64Zplarx8XMmjlF7V+jVeZoS7MS6lvaVvYf7ITwYz
	 6rhatif9zDH3CuWmxQRdMiSHODImOlYBUWUyti9tKG7TJ8if8WNXxdXkRWSRD8b+m1Rcw
	 Ho1TUrU1M8g9QCfelVL63VTzzXj3H+5JSLgJcucEMCIizcA2tM31Ut0C/GoR+4OqdKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23AE1606A31A;
	Wed,  2 Dec 2026 03:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23AE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMD2PM5Ciw9rkV04AA--.7604S2;
	Wed, 02 Dec 2026 11:06:42 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wA32zwhiw9rhI04AA--.32988S3;
	Wed, 02 Dec 2026 11:06:41 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: rawmidi: keep struct snd_rawmidi alive until the last open file is closed
Date: Tue, 02 Dec 2026 10:31:00 +0800
Message-ID: <20261202103100.2-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMD2PM5Ciw9rkV04AA--.7604S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxZry5Kw1fXr1xAr13ZF1xuFg_yoWrZr4Upa
	yrJw15Kry5WrnaqrsxAF4UWryYkFWxt3WkZ342q3y2yF13uryFgrW8CF18u3WfAF95CF12
	qasxGay8GrW8GFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Gb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4
	CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0EF7xvrVAajcxG14v26r4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx
	0Ec7CjxVAajcxG14v26r4UJVWxJr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxV
	W8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUY5Ma5UUUUU==
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

When a sub-driver removes its rawmidi device from a live card with
snd_device_free(), snd_rawmidi_dev_disconnect() does not wait for open
files and snd_rawmidi_free() immediately frees the substreams, the
driver private data and struct snd_rawmidi itself.  Open files keep
rawmidi_file->rmidi and ->output pointing at the freed objects, a
close() runs snd_rawmidi_release() on the freed rmidi (open_mutex,
rmidi->card), and a queued output work item can still reference the
freed substream.

Anchor the lifetime of the rawmidi memory on its embedded device: the
release callback now performs free_substreams()/private_free()/
kfree(rmidi) once the last reference is dropped, opening the device
(userspace and kernel variants) takes a reference and every
close/error path drops it again.  snd_rawmidi_free() only releases
the registry reference, so the un-drained work item can no longer
touch freed memory.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/core/rawmidi.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
index 630d9fc8e9da0a0e7d6a2eded6aed531b094b932..824c37a7773d92d387d39d66150d5bf1778c381a 100644
@@ -469,11 +469,14 @@
 		return -EINVAL;
 	if (!try_module_get(rmidi->card->module))
 		return -ENXIO;
+	get_device(rmidi->dev);
 
 	mutex_lock_nested(&rmidi->open_mutex, depth);
 	err = rawmidi_open_priv(rmidi, subdevice, mode, rfile);
-	if (err < 0)
+	if (err < 0) {
 		module_put(rmidi->card->module);
+		put_device(rmidi->dev);
+	}
 	mutex_unlock(&rmidi->open_mutex);
 	return err;
 }
@@ -508,8 +511,10 @@ static int snd_rawmidi_open(struct inode *inode, struct file *file)
 
 	if (rmidi == NULL)
 		return -ENODEV;
+	get_device(rmidi->dev);
 
 	if (!try_module_get(rmidi->card->module)) {
+		put_device(rmidi->dev);
 		snd_card_unref(rmidi->card);
 		return -ENXIO;
 	}
@@ -577,6 +582,7 @@ static int snd_rawmidi_open(struct inode *inode, struct file *file)
 	mutex_unlock(&rmidi->open_mutex);
 	module_put(rmidi->card->module);
 	snd_card_unref(rmidi->card);
+	put_device(rmidi->dev);
 	return err;
 }
 
@@ -650,6 +656,7 @@ static void rawmidi_release_priv(struct snd_rawmidi_file *rfile)
 	rawmidi_release_priv(rfile);
 	mutex_unlock(&rmidi->open_mutex);
 	module_put(rmidi->card->module);
+	put_device(rmidi->dev);
 	return 0;
 }
 EXPORT_SYMBOL(snd_rawmidi_kernel_release_nested);
@@ -668,6 +675,7 @@ static int snd_rawmidi_release(struct inode *inode, struct file *f...
 	module = rmidi->card->module;
 	snd_card_file_remove(rmidi->card, file);
 	module_put(module);
+	put_device(rmidi->dev);
 	return 0;
 }
 
@@ -1900,6 +1908,7 @@ static __poll_t snd_rawmidi_poll(struct file *file, poll_table *wait)
 	err = snd_device_alloc(&rmidi->dev, card);
 	if (err < 0)
 		return err;
+	rmidi->dev->release = snd_rawmidi_dev_release;
 	if (rawmidi_is_ump(rmidi))
 		dev_set_name(rmidi->dev, "umpC%iD%i", card->number, device);
 	else
@@ -1973,6 +1982,21 @@ static void snd_rawmidi_free_substreams(struct snd_rawmidi_str *st...
 	}
 }
 
+/*
+ * The rawmidi memory is freed by the embedded device's release
+ * callback once the last reference (an open file) is dropped.
+ */
+static void snd_rawmidi_dev_release(struct device *dev)
+{
+	struct snd_rawmidi *rmidi = container_of(dev, struct snd_rawmidi, dev);
+
+	snd_rawmidi_free_substreams(&rmidi->streams[SNDRV_RAWMIDI_STREAM_INPUT]);
+	snd_rawmidi_free_substreams(&rmidi->streams[SNDRV_RAWMIDI_STREAM_OUTPUT]);
+	if (rmidi->private_free)
+		rmidi->private_free(rmidi);
+	kfree(rmidi);
+}
+
 /* called from ump.c, too */
 int snd_rawmidi_free(struct snd_rawmidi *rmidi)
 {
@@ -1984,12 +2008,7 @@ int snd_rawmidi_free(struct snd_rawmidi *rmidi)
 	if (rmidi->ops && rmidi->ops->dev_unregister)
 		rmidi->ops->dev_unregister(rmidi);
 
-	snd_rawmidi_free_substreams(&rmidi->streams[SNDRV_RAWMIDI_STREAM_INPUT]);
-	snd_rawmidi_free_substreams(&rmidi->streams[SNDRV_RAWMIDI_STREAM_OUTPUT]);
-	if (rmidi->private_free)
-		rmidi->private_free(rmidi);
 	put_device(rmidi->dev);
-	kfree(rmidi);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_rawmidi_free);
-- 
2.43.0

