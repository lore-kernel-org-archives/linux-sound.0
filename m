Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057118;
	b=s4K5Bi2Qhh9PyrOxO6Y1zvEElGlieFWqER3Wau7JeyXNr1oUiO1fMDQGPfpwcyenmniH
	 1pR4lfneZDh7qmAw+ZeDytkcuKhfsOWLPZO02u20g+HkO/zNqB8+yE5uSYwrvT0ymVh2T
	 Ds7szuk0+eggEx0CUbFCXvFt8alQ/VADeHurLOvnzrelxC6UCkegusyaHsghyOKVYHfqn
	 ms0djTwqM/mKKAwJVZyWceRURZAL/jjM2+YLKKw0BcIzz8tAD1rxP49S1JYXMTKX7z9jT
	 hRP7o8CW6ZRgIVWlDD3TGXNyeJCNwQylbcou6+GeS3XZ9UxNjMcWAMr0RtQr6DpZxTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
	b=ezcYYAVCkVLtUP/VdZYL+mAcIvcYiIxS78HWIwlv28UdPmGBebIGUed/LgRu9sO4PwNM
	 H1N7VnB0JOTg4PBPS88GrBCKYHph426bue06oDlyS/RAJSxSaGtQjLmMgFBzpELDZ32TW
	 yIY/Rm7HTAcwv2rLn3dQh5DqrFRQIvrNwLyUv9uBFhIBWYFZUZLEhUKQW1AHNTRKmwNJ5
	 AE3sZnCquNjFiv+BbPNqzJ4OiJSmfU1T6uQuBHEQp1uAlM4OjPZOxhWIXVf3zSZcMfzDN
	 BwMNUjCUIbsNCHX7TgRXRYZGQ2zX8Pbre7z1D0RrkL2Ud8CjcD5NgEwMuA//zK0COww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WfT0rSW;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207C7606A336
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207C7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WfT0rSW
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4adf4431ca0so2905613fac.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057117; x=1796661917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
        b=0WfT0rSW80vq6QROS2zk5uCWqAtxAhENgvwLouor4MVifphIcZkCIP2R3esLztQih6
         Cd4eGq4B12fH/tzuMdgZiHRXTjBicI9nMTzyEU4e3DY73AYavvfkf1n7KBo7escynyhb
         36Xfr4AoK/440zGQAj6P4baHojVkMAQpiphPK1tdrIWBuwBja5Vn17+N9W1Jkpru7czQ
         vDt9s6SM5VwoIdKF8PJFVPz2i/JbKMXZbwZ1DjJNQyUk1226s+bXWG7yHjNyiMq/AOsn
         t566ve1kPhDaFFIaiq1ZhpSsGUragHe/knX5nA8OvjTNbeLhmZXWN9+UVZUP0TFDV1++
         ADSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057117; x=1796661917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KJPzV8x6ZOpczIQIeA+eCvk3NyRSJYTIo8qoral+R4=;
        b=kcJux7cey6/7zuaZsiRbrVJfEUbaiPJYKJn+UIELp7vetQrOaqItWPcHRO9xPzs5Uf
         UnpOt/Tm4UAxcQMliCtf8dhjuW2+BOTwLEtld1aFzFZ7B/pOJRn1Bnp7V3ttgtLbsFfN
         FSrSmxinI+80ot/vdjV9uGjm+TpljbHwzFhcvrByfTzey17wjQ0M44rmy3k1DlVNLkWU
         I6lUcUUnzjQue5DusQRLZRZTcuBZb90C2pXe0u20TKmbqi3mPgrHnXSslaJnQTNukg3s
         FDqYnycOHI2rB89U4Hp9QB59wUWCif45fRD0/CHzqisIhzr/rEmXZRXWPCf8NBjU67kx
         RTSg==
X-Forwarded-Encrypted: i=1; AL+hErHwgoLZ8coNQMbG5c2k3J3CXRqxh1PwNXawxLLKZlfC1M79oKZKdBTO+tqqwtDKUtx41272fLh9DFCAag==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ekR2eJLvDgHq5ac7zq/A6y2QbvYtS40/+FlYa8tI3e2rq+04X
	IBdwqNm91Dx+RyagR+VtJ7yJOcG9W/sMWsicHFuUQfDp2JsJiPTKZ29ZT1JHwCn9
X-Gm-Gg: AZFdTZeIHoitLtj3i7FSbi03g8c+/ebYF2MxDvtsge9huX0cZi7WuF4PGOPsQCMazPH
	D8EU912IZbGz0w1NRt7gjXNcimIvV4BABdRdXhMNrKP50vaPSN/ez2PRoplWoo/81LHQhEXzbWv
	sjR7wlVdsRgXYojkFSorfRvk4YM2shT0QBIuq/Ld3P00JYHTHViOGtds63oCPChadgzaQaEhB51
	cV/P4UdPIsFigL8xRcHPDG23EciQhgf7L5ptfLqFsYXkBPhdJtvxh+TxqlftPgkcMGfD3Me/pBf
	/dzxYoR4p9icUo2LXJePhIg6NzJqN7AJ01IhZ++Ka5VKgH0yj/4/ISBTGV6qgQPSwjcjJyCDw3I
	BrsJtQq5bfrqOD9cTIPz8TdC3gj/XgtzcIOUTHa6Fc+CNDXKie9t/ooPW8Dgl/08dwzSyWoKGKN
	8oamefybouxtn+Q5o2AOUndryKZnXAmaLz6Wr2xCYH1rAVIjVVNNeWt4zLwhITJXqd5tgicVzXm
	mT/P8UTeyRgj+xwIGbsX/txkGfFlbMAFc5vKmK2CKeAg0GG04HABXwXPEByLtl09RHM+uoE4p9S
	0V980DNIUPFEXbarmxFcCLZAH57MNdQA6aQLmWyiOWR9K40=
X-Received: by 2002:a05:6870:810e:b0:4a7:8aff:348b with SMTP id 586e51a60fabf-4bc81ca0d2bmr30119254fac.16.1796057116882;
        Mon, 30 Nov 2026 08:45:16 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:16 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 12/21] ALSA: mixer_audient: Add control initialization at probe
Date: Mon, 30 Nov 2026 10:44:19 -0600
Message-ID: <20261130164428.2930348-13-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

Add the possibility to initialize certain control types to known values at
probe time. This is particularly useful for controls which initially read
wrong values and for controls which cannot be read at all.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Co-developed-by: Will Porter <mrwillporter@gmail.com>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 433bb5479d8ef..70ec3274a5e4c 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -38,6 +38,7 @@ enum snd_audient_type {
 static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
+#define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -49,6 +50,7 @@ static const struct snd_audient_ctrl_type {
 	union {
 		long integer;
 	} max;		/* for booleans holds physical int value for true */
+	u32 init;
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -533,6 +535,20 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		return -EINVAL;
 	}
 
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_INIT_HW) {
+		int i;
+
+		for (i = 0; i < ctrl->hwchannels; i++) {
+			int ret = snd_audient_raw_set_one(mixer, ctype,
+							  ctrl->val_offs + i,
+							  ctype->init);
+			if (ret < 0)
+				usb_audio_warn(mixer->chip,
+					       "%s: cannot set channel %d (%d)\n",
+					       ctrl->name, i, ret);
+		}
+	}
+
 	elem = kzalloc_obj(*elem);
 	if (!elem)
 		return -ENOMEM;
-- 
2.47.3

