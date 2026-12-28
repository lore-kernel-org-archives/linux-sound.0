Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461076;
	b=zXmP5Uq97ZXF0E7eyoCSZBEzE14K5jTsrt5lSXu9AY9ClFCrQuNX2Bofxzdo7pgv+tJQ
	 /5SU8VV7ocKFOkh2DXZAywgUe+jlhJphxodaUyMq2KgojqucF+GEfezZ21wWBeRjxV9qd
	 PG9DhY6za+T6FGfOplk6oHURoRqqh//MpgGhl8x/TzcicArkrWlQf30E2r7Gu8G0sQQ7w
	 ow0vJKzvAD0ilVKHYnPecqIa99RFxf5kWHmgE039Cy2v+LozjJhB93AMufsnr07wfpZv1
	 cIkHqwJWlAV9xCg7i0hvxFkCytXMM+oQwiUdwo72dmV79ZOaqJ0FFnq4gn3LXq9arJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XgLQl+OKI9kY5EcSZHI3CAuIHgVXrpKlJ0PlwRk9n+c=;
	b=jSpr7FaCDtyMRMcFc1QFEDc6WfyF4t9pWIh52LE+KBT1dE0VR0V40Tz0ZbfzOHcEsCgJ
	 ggoEMcwHwaP/okr9NbvEp0LwwAi8y2rStKdKxRscknwvcffxB/1zxMhU9OcvwY6f7VKFN
	 nkXOuZ8fVwCsjIhiJfwRA+qG3SLgHyOPww8e+HpZujZRs3RYwpjLorfTKr2up/j24R5H5
	 VsZtubSDs2Mc7AaTJF8D0E9JccPvQe/jZ+bwAzyr+nvPFRM6/qRAsJPff7hdecKdKTr7S
	 lq+1v2ZPdbEeQC1mubCmTngRTVz4PzyO863nSQROpEBPB3VwWPahS4iszY9JB3CKo1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blokas.io;
	spf=pass smtp.mailfrom=blokas.io;
	dkim=pass header.d=blokas.io header.i=@blokas.io header.a=rsa-sha256 header.s=google header.b=DxpjD3uU;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648F1606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 12:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=blokas.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blokas.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blokas.io header.i=@blokas.io header.a=rsa-sha256 header.s=google header.b=DxpjD3uU
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6de3e578338so453047a12.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 04:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blokas.io; s=google; t=1798461074; x=1799065874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XgLQl+OKI9kY5EcSZHI3CAuIHgVXrpKlJ0PlwRk9n+c=;
        b=DxpjD3uUvbmlNHquafSNfKkUkqL6GxKwyw6+QFtkMoIpyrHRYJiLjbZRpcL45Tzf2c
         pdJLJ85ecWsoLpRCcN7sckRqT1bcXLii8zmPcWCy2zlsZXd1XBGwhtejz7uyh+yxb5TO
         8lwXx1e11U2vijiFci4DufES/CipgkF4ePNnjlurXTYqblUoRb2aMia5DkZC3060jhJs
         lrAtF6wSrSXJK25UICUZNT9LwuOf3/FPB1kU/9eJzXqGMt0uyDzyuXyflR3yH287XAnl
         DF2G+BHJzeVb0BdjvP280dPXfJuv5MF3EhkhDJZHse9SctolOUjFWALSs9Av8QslgUfj
         lI5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461074; x=1799065874;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XgLQl+OKI9kY5EcSZHI3CAuIHgVXrpKlJ0PlwRk9n+c=;
        b=KtttKWVMwOnjHKtERYKnwICSukfxsSDPF0t+E8c7lhXRZ6voEHrltn4UJC6MocbvPd
         Do4qGEdTlwffxsTrYhK0rwtfvP25jS8yXRQUeV1bT4Mi9tMli99tLMNk6AmpjOFIgn7/
         m+bLYndsm0GQBq2opy3TCmGQRSZSYmBbJWit5IqDDpCSRMyzHYtdPZMmDWI8sIAxNZYF
         01wVfJY7mOGp6fi6pAHEa7ci4MES4L3Aq6P9P5AnoOIGBO2LVABqNvkip+aHomMDwx0q
         giFEE26H95VPMLi0yLxqeRtgzD5IEA+Hf9hLwz4lVhHQiNiXTC+gGka0Pmvq56sS6pGr
         P9VA==
X-Gm-Message-State: AB4q+uFVx0H0lagHkKTV5Zfvby1StlMIROJ87qCtFDp9lC9N3ZtfRdgB
	G2lNEw7QZUH7n1ydBsb5bMuWcvByiU/ze7NwpDkekLnz/1npsid/1d3BH71WuQk1BOy/FfEDYQ0
	7CS7WYAlxew==
X-Gm-Gg: AZFdTZcu1aYxwWFWhL59Sy6n2PY7QW0XaZMJ1W7i4IW0DzHfZLnrA23X4GrZ7lPRLjV
	weMkzGO6fPrEMgw/HJqRs0kPTLGkBApEOYdOIXzApghJ9YI6yVcMmIQJm2NCxCpLhpM00Fozrrx
	VnmXuwTPA4Cy8ab3OW7bnpxR59eulW84L0g6+UqrLDe+orzPdGPLgJqBtZnkOZOq0P61PwEAGMb
	MU0oy8g8pLEBZbQGZWOqhBT44+DTthWF/V/1wz2FRGMnH5AZrJkdiuSBZdhO/3z9rsC2syBw7KU
	3yjMPkVCY9pwn5EybhP5a/BiuJJMl3nhAhf1OK3Q7n/YIYhbgg26k01DXFqZgO/e6HSEr1SCPpZ
	gTRw809Gq3p/IzdUdpA4et5Su0FxzpwO2WMx2LOspikf/GVJxZ2oK8r9ya2O+NuNUiYIuNaujXE
	m0eC9UH8lEfkk+QdJfIOC4AXMtFtm9CV/c3VIKv+d5l9MfAXBQ/wxIgzG75Oxvwls89jeap+amc
	F/lVn94AqagzK6hSsz3hV/ycyhf3xKF48edpc/F+tfr0+cYkibh8XsFT21+/OVAn5k5X+XGf2aH
	QezFvJrGOowDJn6iWy8nskKFWiBisvYgofxSVdIXdslV8BtkADsHEucsSHuItX44HDn5QqdOISm
	QQ5JL21WzVzZSOs8FXw8=
X-Received: by 2002:a05:6402:1d48:b0:6d0:4530:eab with SMTP id 4fb4d7f45d1cf-6d2ff8cdb83mr9702711a12.32.1798461073669;
        Mon, 28 Dec 2026 04:31:13 -0800 (PST)
Received: from uber-komputer.darbogrupe ([88.118.175.87])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5edbbe824sm3819196a12.23.2026.12.28.04.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:31:12 -0800 (PST)
From: =?UTF-8?q?Giedrius=20Trainavi=C4=8Dius?= <giedrius@blokas.io>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Giedrius=20Trainavi=C4=8Dius?= <giedrius@blokas.io>
Subject: [PATCH] ALSA: rawmidi: Publish output only after copying user data
Date: Mon, 28 Dec 2026 14:31:01 +0200
Message-ID: <20261228123101.1719172-1-giedrius@blokas.io>
X-Mailer: git-send-email 2.47.3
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

A driver polling the output ring can consume stale bytes while
snd_rawmidi_kernel_write1() drops the lock for copy_from_user().
The write has already advanced appl_ptr and reduced avail.

In a DIN MIDI loopback test, four corrupted bytes matched data written
exactly 16384 bytes earlier, one full traversal of the RawMIDI output
ring (PAGE_SIZE on the test system). The Pisound driver requests four
bytes per call to snd_rawmidi_transmit_peek().

Stage the user data before publishing it through the locked kernel
write path. Limit staging to available space and keep append writes
atomic. Short writes use a stack buffer. A copy fault leaves the ring
unchanged for that chunk.

Signed-off-by: Giedrius Trainavičius <giedrius@blokas.io>
---
 sound/core/rawmidi.c | 62 +++++++++++++++++++++++---------------------
 1 file changed, 32 insertions(+), 30 deletions(-)

diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
index 630d9fc8e..598374872 100644
--- a/sound/core/rawmidi.c
+++ b/sound/core/rawmidi.c
@@ -1571,17 +1571,14 @@ int snd_rawmidi_proceed(struct snd_rawmidi_substream *substream)
 }
 EXPORT_SYMBOL(snd_rawmidi_proceed);
 
-static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
-				      const unsigned char __user *userbuf,
-				      const unsigned char *kernelbuf,
-				      long count)
+long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
+			      const unsigned char *buf, long count)
 {
 	unsigned long flags;
 	long count1, result;
 	struct snd_rawmidi_runtime *runtime = substream->runtime;
-	unsigned long appl_ptr;
 
-	if (!kernelbuf && !userbuf)
+	if (!buf)
 		return -EINVAL;
 	if (snd_BUG_ON(!runtime->buffer))
 		return -EINVAL;
@@ -1594,7 +1591,6 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
 			return -EAGAIN;
 		}
 	}
-	snd_rawmidi_buffer_ref(runtime);
 	while (count > 0 && runtime->avail > 0) {
 		count1 = runtime->buffer_size - runtime->appl_ptr;
 		if (count1 > count)
@@ -1602,48 +1598,53 @@ static long snd_rawmidi_kernel_write1(struct snd_rawmidi_substream *substream,
 		if (count1 > (long)runtime->avail)
 			count1 = runtime->avail;
 
-		/* update runtime->appl_ptr before unlocking for userbuf */
-		appl_ptr = runtime->appl_ptr;
+		memcpy(runtime->buffer + runtime->appl_ptr, buf + result, count1);
 		runtime->appl_ptr += count1;
 		runtime->appl_ptr %= runtime->buffer_size;
 		runtime->avail -= count1;
-
-		if (kernelbuf)
-			memcpy(runtime->buffer + appl_ptr,
-			       kernelbuf + result, count1);
-		else if (userbuf) {
-			spin_unlock_irqrestore(&substream->lock, flags);
-			if (copy_from_user(runtime->buffer + appl_ptr,
-					   userbuf + result, count1)) {
-				spin_lock_irqsave(&substream->lock, flags);
-				result = result > 0 ? result : -EFAULT;
-				goto __end;
-			}
-			spin_lock_irqsave(&substream->lock, flags);
-		}
 		result += count1;
 		count -= count1;
 	}
-      __end:
 	count1 = runtime->avail < runtime->buffer_size;
-	snd_rawmidi_buffer_unref(runtime);
 	spin_unlock_irqrestore(&substream->lock, flags);
 	if (count1)
 		snd_rawmidi_output_trigger(substream, 1);
 	return result;
 }
+EXPORT_SYMBOL(snd_rawmidi_kernel_write);
 
-long snd_rawmidi_kernel_write(struct snd_rawmidi_substream *substream,
-			      const unsigned char *buf, long count)
+/*
+ * A driver may already be polling the output ring. Stage user data before
+ * publishing it so that even a concurrent transmit_peek() sees only bytes
+ * we have copied. Keep short MIDI writes allocation-free. Stage an entire
+ * append request together so another writer cannot split its message.
+ */
+static long snd_rawmidi_write_user(struct snd_rawmidi_substream *substream,
+				   const unsigned char __user *buf, size_t count)
 {
-	return snd_rawmidi_kernel_write1(substream, NULL, buf, count);
+	unsigned char tmp[256];
+	void *data;
+	long ret;
+
+	if (count <= sizeof(tmp)) {
+		if (copy_from_user(tmp, buf, count))
+			return -EFAULT;
+		return snd_rawmidi_kernel_write(substream, tmp, count);
+	}
+
+	data = vmemdup_user(buf, count);
+	if (IS_ERR(data))
+		return PTR_ERR(data);
+	ret = snd_rawmidi_kernel_write(substream, data, count);
+	kvfree(data);
+	return ret;
 }
-EXPORT_SYMBOL(snd_rawmidi_kernel_write);
 
 static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
 				 size_t count, loff_t *offset)
 {
 	long result, timeout;
+	size_t chunk;
 	int count1;
 	struct snd_rawmidi_file *rfile;
 	struct snd_rawmidi_runtime *runtime;
@@ -1681,8 +1682,9 @@ static ssize_t snd_rawmidi_write(struct file *file, const char __user *buf,
 				return result > 0 ? result : -EIO;
 			}
 		}
+		chunk = min(count, runtime->avail);
 		spin_unlock_irq(&substream->lock);
-		count1 = snd_rawmidi_kernel_write1(substream, buf, NULL, count);
+		count1 = snd_rawmidi_write_user(substream, buf, chunk);
 		if (count1 < 0)
 			return result > 0 ? result : count1;
 		result += count1;
-- 
2.47.3

