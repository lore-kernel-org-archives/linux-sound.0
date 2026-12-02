Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181061;
	b=L7VvI/z1BNwjp2QPL2co/sBWwzzMS04Es4V2JUWa8RbxVmvqu496kKgwzwkKuPUaD3gR
	 GeMwpRvew1D++Z97CUAaqDPZviaX+J6eNMJdI5kuS1hkm5/ITyiZ+RFDzetX6mROqHZ6b
	 5Eac2Gjzw77WKuDgirVXFQNsEgEHbwwmJOjIKHAP+Dx8QSKKTb52D/mufESbMfXxA4ju8
	 3CKPSC1GKRttzX3sqoGBWq3PJoEDxTO/y5ltU39xW0yQAaUht0+2kNOxhhaiEKxtmbBra
	 IGTOwtmSuWq7dK+kZLykbAdh5u+JAmierzeXjo4OiYwc90fJJdUBPvKOZm52Km7bjNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181061;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=19XPv3d5PI1CnzqstxhRdVNe70xhBgTmuw+gO8aQUwg=;
	b=TP7WfL1KMVg9vGSMjEtOISpbF5sagWQIt9xSvVC7UDMRT8XQUI64mUJKQM7ip9pied+s
	 2BZjFts34twuQzb9+NSh+rfVsVrfMyFd/wI2N7FObLy/W906wq1SyeyJspNrCB7YqXRJe
	 WQa94ILqBIVU8FugwB3KMEfd5qY5Mp6LPGJT9J7yaZJC0IxSjmjOqLrmuyxCGd13AzxPH
	 ZM782tbGP7nmt17e4nl9el9eCASOewDFZz9tGFxPh6rHGrqWc4iL9TekyuaqbFk+hS9JS
	 5Oor+lvXb4/s3EJpLzRXm0LlulDMKaTUNH4QE8zpHKhVRoBxGTKMslyLxCYZOcUE39w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08B85606A31A;
	Wed,  2 Dec 2026 03:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBGi8xAjA9rzmQ4AA--.7723S2;
	Wed, 02 Dec 2026 11:10:56 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wAnzBX0iw9rvpE4AA--.26958S5;
	Wed, 02 Dec 2026 11:10:55 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: rawmidi: do not free a rawmidi with open substreams on single-device teardown
Date: Tue, 02 Dec 2026 10:08:04 +0800
Message-ID: <20261202100804.1-1-xuhx@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMBGi8xAjA9rzmQ4AA--.7723S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7WF4DWr1kCFyftF13ArWUurg_yoW8Ar1fpF
	48G345trW7GFnYqwsrA3WFgr1UJFWxA3Wv9w18Z34j9r4fXryFgF1IkFW8uw1fAF4rur15
	XFZ3WaykGrZ8GrJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Kb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4
	CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0EF7xvrVAajcxG14v26r4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx
	0Ec7CjxVAajcxG14v26r4UJVWxJr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI
	0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUkylkDUUUU
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/

An independent teardown path calls snd_device_free(card, rmidi),
which runs snd_rawmidi_free(): kfree(substream) for every substream,
rmidi->private_free() (which frees the virmidi device data), and
kfree(rmidi) -- none of which waits for the open file descriptors on
/dev/snd/midiC*D*, and the virmidi output work queued on the global
workqueue keeps dereferencing the freed substream and device data.

Refuse the free while any substream is opened: __snd_device_free()
unlinks the snd_device wrapper but leaves the object tree alive for
the open descriptors and the in-flight work.  Additionally never kfree
a substream whose ->opened flag is still set.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/core/rawmidi.c | 5 +++++
 1 file changed, 5 insertions(+), 0 deletions(-)

diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
index 630d9fc..851509e 100644
--- a/sound/core/rawmidi.c
+++ b/sound/core/rawmidi.c
@@ -1969,6 +1969,8 @@ static void snd_rawmidi_free_substreams(struct snd_rawmidi_str *stream)
 	while (!list_empty(&stream->substreams)) {
 		substream = list_entry(stream->substreams.next, struct snd_rawmidi_substream, list);
 		list_del(&substream->list);
+		if (substream->opened)
+			continue;
 		kfree(substream);
 	}
 }
@@ -1978,6 +1980,9 @@ int snd_rawmidi_free(struct snd_rawmidi *rmidi)
 {
 	if (!rmidi)
 		return 0;
+	if (rmidi->streams[SNDRV_RAWMIDI_STREAM_INPUT].substream_opened ||
+	    rmidi->streams[SNDRV_RAWMIDI_STREAM_OUTPUT].substream_opened)
+		return -EBUSY;
 
 	snd_info_free_entry(rmidi->proc_entry);
 	rmidi->proc_entry = NULL;
-- 
2.43.0

