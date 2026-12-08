Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734521;
	b=mL/qExGOcouMJSoG1tWkTcljQSN/PSpi6LWlLEeUG+vOECBLLZEYlbLD7rzWE84hDY+o
	 780YmZESVXtkupLNVHwlVrwLQqkf2aLYcq/SB3rE9l9lTCGpzB9oY7iUWNpeM6m/tu1BQ
	 iUK3rknMCXzOc9/ixXf6BshtXJ82IxylVD8fV3vwkVaj5SfzQa7QgzehLY1PakTMs4QQ6
	 sf2Nhcoo8geOsCI6PokNxS5rXFPWroVh+Ni/hIu+NgcMWYvostmXmfSocfL/yI+W4zEo9
	 abGgxY8pPRlmR0Kx1oYAlCzg3GKsttbFH0zsZ+sWukDLI2VNLIVt/+tbGZOR2qYqqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
	b=LGNRkbQUQ/d9TcDEthHOLrc1Hizig1UUg7+zgH/LUrRYI7E2+omo5ea2K26Xw+kbelXi
	 Teu7xvoo4d7Gqkq+3ht4hGMHZvdufHoCglFWzkkbcCpyiZCZqwod+BYaNwjm5ZIvNjtP3
	 +hVfElsCJQLtz3iu8AImmsuoHb06mpW4XEh0HgM6PQKhg/xOVBaegVLyPSxGFAWkIw8C3
	 eTQI6Yk02e/rJ9w6B2iM+7QAnBIDZ4Pw7iZKEc9d5aB0FYI9/dL+Y+hNYveSQJL4kZ2VJ
	 iRyKZXukAx/c6pmVh7677oTol5DzNk0nwEq7xa/KEdYIeOCyymNwHAP/KLpd9LosshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBSM7hSL;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63C1606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 12:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBSM7hSL
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385d8a00598so6240684eec.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 04:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734520; x=1797339320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
        b=JBSM7hSLB7s1JADpUkZkuK+f963IhzsDQs58W2lWMCgxI8p9VDsCKp3u84cQT2AXMV
         ljrKFdgsMntpLZ4C4XFUQkzyA1FYN4RMlszVJaKHr2zEYPzzAIx3QSaVFL09hH/iuD/u
         qs2k3IOm4i2QP58Gy8vuV5k3IUnVYbTOvwfXrxwIA0vya+RGlS6X8Kxq5APXtNTLp8+c
         mBpitbbDxLZsI3iAUMlutbz3ZCnZUg1CYQYxbkUzQCfPHhcnh4h7i8pQ1bv+eVrXOnZ9
         NFaMO5EDwqLepMTSRCPDxUbUNXlOW5/lyE9PRkPVxSbqVU/hNW4nm4HWaHv85TVZVaU2
         PHxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734520; x=1797339320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
        b=v2DnL5bvAKngUCwJQxu3cqcPp1LmOMMQ5oC0JTgPxdBIwVXWVnIR8aWQ//5KYh5ySY
         9kBqQv4NSDlNWNliUAkHuECEivTH25O7yhNAhMxvsRkNLi46GARrb7O4qSFFmFcayqD0
         hRaTJSa2zUSrYTj08EUc0eVqkDPfcxe0ivI3TlfT30nEOINnxlp1xJZ7Pp3nltVoaDeR
         NxQUQDGiGGoqc5bF1s/FXqnCpX5HoTJSsKjZqbuZ37B3QJixbAUTVGXUzm11tqAWdMR6
         7edCTJRhTJ3FnGSUse465iYm/5/Fav5AjiDBVm14ZVCbzvx1hDnYmNf/qXQsDYRc4TDo
         xuiQ==
X-Forwarded-Encrypted: i=1; AL+hErEu9FIYa1FPnBDBOE8yxfj/oCGnTon3W+wC8AQUYI/jemkjXuGfKgp/CNfaPuUReQ9uUMEyqa5m8NRx1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBMwB6xSnrBrZc6rDzepN9TxygoNEbbTT+XWPmmGyehYCk6bb7
	F3eVMU3jT9XBnMkrQCuh1Skri5UrNlX5MbcKrp3DfWuXwfWcu5fTQGpbYXtL7KIt
X-Gm-Gg: AZFdTZd+p18IyS7ade4ZlrbGuJ2M+8h17S31t4fwoJmRMR0BghyP1cbvVMSom6nLlB+
	cjMij5Dd+RzlCnmE1IJ6nl5rTmhwlvHXjg+DmR0xIKiQhE3qJtRJlCCG7OQCiT6uspYflXp4ouc
	gTIy+R++vD0+ZJw2Hi9/bo6fTXmc0rdWED1pYGV9/yQLkou2gSOcE+iz3E+mTbXXYBsiT54OlKm
	d4jp+i/gvDf0iGiHuAwjNrKzfN+T47fn5pDpDagTTQ94U92lPU5xTdHpM+3v/Z89ngjcc1NLi78
	2zS3QkyK7my4IZKqFVTVbJWR3rLOPL64ltzJQ2TF1lNj1QRhib9ak+GZj5jWe+14K0065l8fVnd
	Z7Y/HShwNzv8juht9ig6gcBmPIswYmGPArwVv+XUhNGwcWjkjmiAtqwmvkusFeET+Ruqqg1vntK
	oAMzhnVNXXtOQAV2WyQcT9RHUoq0U31CTH7f8N4T/mRuHU/V81Ip60JOiW1BJVaLsVFN+XsIgT8
	uwUphwm6YTnTcb/wAHad3lW+QVYdU2k7v0MK+FtSrjXU0MSZ5y2HQ29h+r6choK/efzARH1Ncf5
	raPgXuOPNwwNfNVWU80GWWwaKnTT7i7HC7aiWwghy4QjzJALLX8YWw==
X-Received: by 2002:a05:7300:8a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38751fc4e22mr14228042eec.2.1796734519691;
        Tue, 08 Dec 2026 04:55:19 -0800 (PST)
Received: from LAPTOP-450UDG4J ([223.185.130.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm52604414eec.20.2026.12.08.04.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:55:18 -0800 (PST)
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
To: tiwai@suse.com,
	clemens@ladisch.de,
	linux-sound@vger.kernel.org
Cc: perex@perex.cz,
	v1ron@mail.ru,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: oxygen: Xonar DG(X): use s8 for the capture volumes
Date: Tue,  8 Dec 2026 18:25:09 +0530
Message-ID: <20261208125509.2129-1-yogeshgaur.83@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The capture volumes range from -24 to +24 but are stored in plain char,=0D
which the kernel has built as unsigned since commit 3bc753c06dd0=0D
("kbuild: treat char as always unsigned"). A value of -1 reads back as=0D
255, and change detection is wrong for negative values.=0D
=0D
Use s8.=0D
=0D
Fixes: cf218b2ef345 ("ALSA: oxygen: Xonar DG(X): modify capture volume func=
tions")=0D
Cc: stable@vger.kernel.org=0D
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175433=0D
Assisted-by: LLM=0D
Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>=0D
---=0D
 sound/pci/oxygen/xonar_dg.h       | 2 +-=0D
 sound/pci/oxygen/xonar_dg_mixer.c | 2 +-=0D
 2 files changed, 2 insertions(+), 2 deletions(-)=0D
=0D
diff --git a/sound/pci/oxygen/xonar_dg.h b/sound/pci/oxygen/xonar_dg.h=0D
index 24d97721c247..67c9cb42bdb6 100644=0D
--- a/sound/pci/oxygen/xonar_dg.h=0D
+++ b/sound/pci/oxygen/xonar_dg.h=0D
@@ -30,7 +30,7 @@ struct dg {=0D
 	/* output select: headphone/speakers */=0D
 	unsigned char output_sel;=0D
 	/* volumes for all capture sources */=0D
-	char input_vol[4][2];=0D
+	s8 input_vol[4][2];=0D
 	/* input select: mic/fp mic/line/aux */=0D
 	unsigned char input_sel;=0D
 };=0D
diff --git a/sound/pci/oxygen/xonar_dg_mixer.c b/sound/pci/oxygen/xonar_dg_=
mixer.c=0D
index 2179ff8e4d86..425f9345e244 100644=0D
--- a/sound/pci/oxygen/xonar_dg_mixer.c=0D
+++ b/sound/pci/oxygen/xonar_dg_mixer.c=0D
@@ -176,7 +176,7 @@ static int hp_mute_put(struct snd_kcontrol *ctl,=0D
 =0D
 /* capture volume for all sources */=0D
 =0D
-static int input_volume_apply(struct oxygen *chip, char left, char right)=
=0D
+static int input_volume_apply(struct oxygen *chip, s8 left, s8 right)=0D
 {=0D
 	struct dg *data =3D chip->model_data;=0D
 	int ret;=0D
-- =0D
2.53.0=0D
=0D
