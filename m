Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575613;
	b=S+TpyHq2YTwSEx3njomNsiPhO4HHhWbRTih1bosQ8TldEBs/kkTIgafnZEDND6pLhuQE
	 O9ykcpJoadMNEMDBPTqKYFQtzA7I/woV5OQe7XszFfJKRgrctpqlmsIwULyYWav3+lwI8
	 AuUSu4qMH3kOKaMzVyoH2Z48RQNNizVxMgv8kNv3bznZ9EwvUsYaWq8Q4Qyvr9m3VNc5V
	 UrOwdgWtYcxR4YB3PTvE7mtp+4Ivphm0DUWUUYFGvI4Y/ztOS5HGqKvk0lpwTXLQDDKka
	 1ZqWeDdl7Vi+JoYi8tdnc7K0WDrXwyO/7BNJUGxbJmw6HWELVkMQLFCreHEj1Am+bQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
	b=gE1yt8RsWYIRTriMkCyONfbV9PjpLdvgHgtQfNvyKuBNvn1gbYZ9TopinCr1j4lErHGk
	 cyXQq62UoEn6m1C1gr5HFbkad3MA1G4Jfz6Bn6p0U5Qkqov9gIjntt/uKBkbjvcl50Yp8
	 UOhiOlc1dHxA3xZd0Uzyi0T7nLRWR31u2JOGOUQkvjbR9DP7miQ4NNyqHQTNbJXuHgyzy
	 UpmYVIR1Zwmfn6MWBRCvrOvpFQkQ6ApNbWyYcYN0hBrW7tB5ZDN76JgFxNGtK2bPyRVYf
	 +dj4P31fwiGkw4/F8B19J8wmXScrOqdDeoYLcTAU+nD5R+KE6Q4YUvfBE2YlG98gsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncNVd7Kg;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E09606A326
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E09606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncNVd7Kg
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6e560e00a86so1306418eaf.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575611; x=1797180411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
        b=ncNVd7KgAG1FPdW/1k969ZiYm8ZX0TVYekfndFWO6rcxOBqzX6lTODryypQTxi4vRk
         iS9D9k7jJDXdMCrkc9B+G58r20QKbhivEpoy/AG7k8lyS7uMoL0gQd/q412TMyxd/ZUY
         SwODUrrIEGEouhK4H1rNpLrYDrdg3wTyOk6yeOuCw1hPIwwje1lzBwnyP77NAevAtzKb
         IwmrazngWwx9egNNXWrA8LWTgvqM/sW0K+PucBb9ulz8kZ0ynH0j1w5Ht73jHLx4FjCN
         CecTQpZZ0vH5HrsHTlH9o8xA9z31/G6Drcr/4OWgZj0mFBXxPALroquNVaHDdX6kqJui
         KZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575611; x=1797180411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
        b=e8ydE/rwfEgn+YFSztU4g4uF3MzuZzD5Wb60d0rc4I+FW51AkiASveSBcNeSgwZzsD
         SOYk29FlLS78+FsD6t3tQgyRVpIljK4vmRGY6NLTcqwCYmnkPFc88QXiuMe6pmr0l5Yv
         KTMJlXJcjoG9gzyJUYJ8DVTj5qjfFCTpzds3cvP27pkIy72vTpuhaNqwy0S6r7ppylAC
         dceq+lGIWVthVWOiKtv+sMkuLtZ34ZVM/yT8X4zxXuhOOCULuzDObDTz7bXVTurxHLJW
         CzwPqlKUFVAmqy7MeILKYlWNl76B5ipdQ+NoT2Z5s+51H+mL4l/CgBEyCSixibiiqK5w
         fjrA==
X-Forwarded-Encrypted: i=1; AL+hErECQRI28dE7gqwCjIZZ4cmoWmFwpkGVU8G0qsomvXKNu+/b7xC0k0+kr8KjY2rcGD1LjpzuVVsG89SRlQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8xxW/Moawrvt2+QQZ4bknqFkwJnRY0g+S2cAkleZRj24OQb7tR
	dYLh8pZzsGmV6AfH3/hVQyi0SH+KRRfandXHAM/x3AfOkl9HgeIoHaBf
X-Gm-Gg: AZFdTZebW7rkXYnoORp7+nFJ74ic8isP5UyuJiVatSI007xDEBHxDnK9Tu1JClwFgiI
	HGmGpk0O44e/S99kq95a338m3OjN98hPpPs/xPJ2v/tFc34+rbZbingBOCMR58Yxc171bBZGuf6
	1fSuhfzMbvG5d8af+Dm57mn5VVdsSpm9VZSYmclbfoAjenzolEPVZoRZFIG9BluaADl1bdLjyr/
	Jn2hzl0D1ZbERCffoBvdpVaKfAY3rMzYc4WnYk4LhleoMDZ7CRlFBNtHI7yGeIELWgBO6NvAB1r
	NzAQ+3tcmKNQVEq5hpe0GSaxvFVhPX5+ViTJxrzXh7yDYS09GL54jxvjtfEq8H8Uve3g8RGkOwa
	wzonluk8UnYoH5dv212MQg27NHz5S8oAeD2z9YU3YmtzLYqZW4d/V6Ud3QoD7bXRYitoZ1jHLDn
	r4vqoC9Y9dX/G7WxuPjR+66Bm3u3XdfMDd2nYn72DHksNSktuIT7vtvw6f3FjvwE3xBzms0phDD
	/rcv8opKTlUZyRGd2r7iha6LktgN3Xe0r0xyUovzjv0uZCIK/W0ImUHSsqqSObbNEDJqCf+otHD
	cW4M007/cs+W/KiKOz06b18Aik6dXdKZPto9iqAG/Fwzq8oXz9JV/Fv7L04FAQ24UAQ=
X-Received: by 2002:a05:6820:3391:20b0:71b:790a:9eb7 with SMTP id 006d021491bc7-71bf207be50mr4933663eaf.55.1796575611592;
        Sun, 06 Dec 2026 08:46:51 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:50 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 11/21] ALSA: mixer_audient: Add integer range checks
Date: Sun,  6 Dec 2026 10:45:55 -0600
Message-ID: <20261206164605.3509988-12-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Add range checks to integer parameters to improve error management:
- Reject out-of-range write attempts with -EINVAL
- Prune out-of-range values returned by the device to the range limits

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 4b20db9a82e24..433bb5479d8ef 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -44,10 +44,10 @@ static const struct snd_audient_ctrl_type {
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
 	union {
-		int integer;
+		long integer;
 	} min;		/* for booleans holds physical int value for false */
 	union {
-		int integer;
+		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
@@ -425,6 +425,12 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
+		if (val < ctype->min.integer)
+			val = ctype->min.integer;
+
+		if (val > ctype->max.integer)
+			val = ctype->max.integer;
+
 		ctl_val->value.integer.value[i] = val;
 	}
 
@@ -448,6 +454,13 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	for (i = 0; i < hwchan; i++) {
+		long val = ctl_val->value.integer.value[i];
+
+		if ((val < ctype->min.integer) || (val > ctype->max.integer))
+			return -EINVAL;
+	}
+
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-- 
2.47.3

