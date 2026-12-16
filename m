Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429943;
	b=VQjFfiILeqsI/YOpN7mHNzJwXxiJ0xTX1h6CS4IR+22y2patZfR9kD7wS3jUWtNzjT85
	 FuQCB6NH+4jbWrthuMi7yJ33puWkldM6D9z6R1vW8Bx7OhLvB/bbi9Z2fJXuMarIFbzUI
	 Bfih9bK7MFrcC2oacgbNv+d9Mi4omjhkpDgORX813h51iErlnKJ5jCAb8rZdXKguZGgJ4
	 UX0ERimg0poOgohXBcBh9E2JQOsopJQoqHvotDUAs9fDYaARNFHWxc89MQY3ZGtkge4WG
	 OOrO7UOAgF7z1rZKQy09YJH/FLl1P/FVxHD9NnCvSobuSDALgRel4LDVl4dB3AdlDLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
	b=gttI5iCwPBOOvKY+GKJR6KHbR6FG2EpCUwi1i2l0SdSbne4iQRO8SX/KLUEvG1m5qb91
	 4dRQQqISY9BIWa2l3hDDiknLLZGWuh2symoa7oXHDQnfozKovQHAagDj1WRkEVpU3u5UN
	 uDTPprx2tfRmFxSug/97GSv2ihZec4808X4dxV58OjZAVwf80anI02kkNwmLGJ5JRYVla
	 QklgPxFASGAUTZG169jPY1xJeIRBzCrY0u/iU1/NCAHJMZYOfZFoJOHqrbmogR6WLICKk
	 uwbIw2RxnepMHwaz6aXxS+0qhphnNHooo4FkJuum2t1SGRHjvXsYAqkHPsWydoOb4Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh74HHiS;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEEE60A260E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBEEE60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh74HHiS
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86621a2b50bso344582a34.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429942; x=1798034742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
        b=Zh74HHiS05odGT29MPRItN23zKTOCAqGJRFZyMKIcpDIET0Fdy1NQUrQ+j00BoMnJe
         G1b921e5RyX7YVuGXGvZJLxBZ39xaJx1UmMU/2GbAn2+Xk47DBAi+8VGshT9URZyiVCm
         f8fJqWrgBgoEIaaH5yvnVlC0Rxog167BKVxAozhLh8FZiCShyfg/rNjHYCpeoYOvLiJa
         yRrP8sEucJSLE58B+cDeIEyD3Ca7sOYVqF/5/DNzlFiKhk29zC0b6wHC48tR5Ivu5765
         HnnbmaO77zWyhHzx6kKfi6T3UH/2hl+9/rW0RgtfXSQ5p2HXoZeir7BhlLzwT/nBWiuH
         fZug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429942; x=1798034742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h89NF+uCTCllZCMEBkIxQ0P0wUdD5SXM1+YPwB5T/Yc=;
        b=dc/XvGNPv2cit2Uy2qW4rMSM17IKufI6ry11y+pQ8AlgQn8CHSKFjdAlHDmPij57LJ
         K/bpoGer0RXWgteId1NIRdtXqbAOBN+LFF+sR4tVh/8VezgAr/3FhsmoJVg90tFpmjCj
         pi0Uuu61hoVcgBTOOROeBGqSsNWypZHZCsoFDPqnt7znUS/nBboN8irSVqA0d6/3eDq0
         dLOGwSXkCI4mGWWvEpFa3QKS+53r6XINcVtFOw42iTbErzfrGwIq8W6VxnP+LfLLcwNc
         Vpms/VXiP9WbYpCgqMeYRxQRJKZisy0dcreTG4iRvIe/3KDoKUCvBB2MtwYLgpIbAFvP
         hgMg==
X-Forwarded-Encrypted: i=1; AL+hErGMZMSdFGd49Cs2aj/FGO9Nsgze9KIL/a8MD8LvTWh84JHQetMTdwmOA6SlMzSxSYpdIq+yfZJ4RuGJvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpYNJ3cPxOeZ2ej//bJuEsTt/bPRnpST/VXl6XegUKbjVbRpql
	/iWl0De+Uxfnf/Lw4fXiAopxOtUV+3mMJ3OI+o9Y+rl971T/YJGIKr0a
X-Gm-Gg: AZFdTZe1ZR/88g1bjFFe75jcPu4FIEb0jEZDfL2P20wH5erfyK6oG/kA4TtNSUxj25/
	ycPjL641OIVY6c2i+BpbvpnIIhf2WbMyfnXiVtm3nX+0dK3bmRMGfCnSbXnfuyNZH+pNnvJtP9U
	ZwFEL+Pp6OzjhSeYl/ZtpCGPO68GMQig5PfA4LqW9Kn7d92yki19kHUdSNBbyu9TKJZeSVMN5xH
	xSMa4Kc2Yy+xyQ5QleDOxvUEGZvouZsOyBkPd4SQNyZQWPPGVSuG/TD1MfJWp1wSeOZB7qDeG/E
	1DHB30YD6RepJyuFdQYE4Epshie6BFYjrSsoZp9eIRZwAnRLSVpMl4ijvZVIWFZbIkPE7bdUZlX
	QH7RE+KJO20DpapRIeywJUURzKqcYQg8oX4k/UXeEaJkPJKLRtTudJTfd888EZVHctt5LNhfNXN
	zn+pLNypJt83f4u6qs+4csFRGfnOVqJlg06OidRDVi6ZJAuKRW5G3iIZBlCNgai8bUt2SkYCtSK
	rX7+x4yvH2IaB+pYzo1j4b+0w8nj5rqVyjf0MRQlk3TQVBpPM6EMXgVffEIvOI+NF2FBJiTsre4
	ZaenjqeXjKSJDa9t4lpMS43lCgYqjTqnF43nDMwNq4YsvL1UvnzvXKGFYRPPt9i6I50=
X-Received: by 2002:a05:6830:25c3:b0:826:b77:adef with SMTP id 46e09a7af769-8661ce0c704mr2116894a34.14.1797429941689;
        Wed, 16 Dec 2026 06:05:41 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:41 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 12/22] ALSA: mixer_audient: Add control initialization at probe
Date: Wed, 16 Dec 2026 08:04:59 -0600
Message-ID: <20261216140510.908450-13-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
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

