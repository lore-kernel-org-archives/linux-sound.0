Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728342;
	b=Ez9JZQcHas/h3VGKMin01+03oMPhaAxawgXEfb7FOUY7xoe0SCoblijNRqf2w/3wU/vK
	 QQuEmoG5+R99AfIaWxTvlVVqNshVUbN3hFtAFPskUhrGH7opc2ciQcWjqFAOmlOcJ8loU
	 bh5QfH/103/wg90X+w6KbHCjeUSesakZFQvDXuHE5BzXZph0PMTk5kA32RxwzZTAmU2WW
	 IcbRqZTrZdlk5a/VIWuZX3cZu643jPwArDIJ49Wrd70XJCv+uIg/MYaTzgaDYFGUHbpWh
	 +5xfd0gNMoGHGYb55Xbu/6tjvpKWniUOV/xuP9j7VyCQYS6Gkhz0WGKL+b1f9Dl01gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=awJGb9H82Gy4cz+2v97YagVZhyJIIXP3aAdSSYCzozs=;
	b=xf3Es/lnYFC1jPJ32RCLk8b7KzE5FGXYNTjPB/uH2cNDEJu62yoWAbNKVOcVbpTt5XK3
	 qNfCkOKlRZAdGwyeIfDYfqBdt5r6n0iWl3D/DIGf589/7H4yNKkKfHARmGxMV+6cTyTBj
	 qwYISaAELXpVS5r80Lo4+fjMggiZK+2yq6JXtcjKj1T5M+RV3W/RDKw+tK+lIvB6mqRiy
	 oOaLdg6U4qDLp27xv1A1ol9zdCzZ1uN8NGibL135wj3PZGO+14mxhXFyfYUfACufFaknE
	 4Cfn0e5beBhps9r1XSfOnc4+FstXsiMIm1LfLeZMpZoimyUwfsCAzzusnEEM8o6WuPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ly7wEazC;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCAE606A685
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCAE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ly7wEazC
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so458907a91.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728341; x=1797333141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=awJGb9H82Gy4cz+2v97YagVZhyJIIXP3aAdSSYCzozs=;
        b=Ly7wEazCTMOQMQEpBu/x8HYevxO1Q0X3xkL6bAMpjkJvlCWY1MYd7oc6xf3qNAE690
         8DhV5c4vWPOyU7dlb1wwE7w2WK1gsG6vvXuTxGzydymxrVdq7ElVM2LndLpGWEtnt5Xz
         5g1/8hjix5cDaTqirl3hb/XZc+1cLGJBRH3lODcs+ihbcDxdZo3F0QpJT8Hg0nkqV1nu
         RMaZ96lVy2/3Egi93JzaCokKyde0Clj9hBQ07hrpvgqchFpvNNw1GomKwFZ4DiOXAxUR
         41Mag414O7WFcyeXTEjPSTwR8IUpreS/tN3ZdMugLbII1107yW4jLf8+wvSPM3t/z1bs
         QB5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728341; x=1797333141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awJGb9H82Gy4cz+2v97YagVZhyJIIXP3aAdSSYCzozs=;
        b=mQ/YvvUVqpGz+5Xk+2eLv3aYOpVjrdErKonUlANkQRthEi6iZKGmUzC0ww6FJxRFnQ
         7mIXNiJoVVtfujIUSzagbCvuUGteXYTsTNlgXLhB4k0thIStKb7RSgPdrFzJ8o0+PbX5
         +Gkd7Maf1Zpun0GNhvlXhAklmj5eaOCXGxxPxK6/AP15KgJ+KBhBoVqsxRITDHW89mJe
         FwJ0cB3y4oMBiKpSdyrKRoSgxcbWbNW+1kC+D+X3M+B7eNm+WdoHIgTlt6Nnm+Nd/dw/
         hhLFcqF7aT/fiEWlGkDltcX7YnZoSUPzmN4KdAXywGB5dCnl+ZE7S4cYk+Ia8O1MAtgH
         gN+A==
X-Forwarded-Encrypted: i=1; AL+hErGoGBPJRsHN2spjnQIJ4aIJTU/+Jkxj1Tj/pAe+FsaOgEzeEqYQFj2Z6LrTSouKArnkm0eUIWh42CJyhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uERzxksm9RPl8xY5e+82HDoT0QCk8p+1Ug7v6CzBdumZSq3dhbU
	pBAe79KWLRFNi3qgUZZwGjzBOBGaeH2A8k9UnzTqCHhpnjQiarKgz6JX
X-Gm-Gg: AZFdTZfrWms39hvo8Sw2/X8O0sgrTMEmP3r11qzPMk4rfZ1g5fiIAHlGBjG6/Bm5MqE
	WXFjrP5cTHORNvNIP6xM+Vt6eJZ5QtLc0jhtyibCWHZPRMH7R9A6Q+pyim3jl9Ak+sB14Xx5fIy
	vjj/oYzLvasbtiq0xD5RWtRJJLx0sXEqQuvV+T5zZRA/W8b+bgjJxX3HUgM5KXZ8YRB8asU/JwJ
	lRONg/GblGdrycr5O3GMbsUZaUGR+gjYtKysKGS8se25GNRMwzs6hLlkiz9tAMK7S4kthwgbW6S
	5KfIBDA+jdBUnk4Pl5H3o3tTNbGesIS9jJS6eQHyJGyFRM3TiV5emwyCe6Radg1AKKfMKFKnEtZ
	gZqu0QCsJRmioOqZcXUWuc4kLlkObyEN6IBzPadB/OTyuawPv+vEd2z59zlKlkMNL7yeb60GGC8
	zsGsrOXAs+jSxSyFlxImkSI1Ik9cxyH8TEoD3IQ+JhYyvgocqDV8c11vGNmcJwF7tAHJIlL6DQC
	K0BYmaDe4VXaphutoIjAIt0C+yMVcJfQ+IP0lMtA8oC1oaW4h7F9zSC0pFHlsvvLkIbrHCsoYUN
	nW76cjbb6Pe9DkllblUq7fXItARbXf80aqfTQXyKjPlBwmzPVvM2vzR7qUkK2O9Y9eAlMWeSRHX
	fnQdzJaUMbqxco/AHFs+6Q/ESXT0AAuwp5W937M56SJMV
X-Received: by 2002:a17:90b:4a4c:b0:3b5:29e:11aa with SMTP id 98e67ed59e1d1-3b84bd9b89bmr1333650a91.43.1796728341490;
        Tue, 08 Dec 2026 03:12:21 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:21 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/6] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Tue,  8 Dec 2026 18:12:02 +0700
Message-ID: <20261208111208.58926-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Fix several runtime PM and clock handling issues in the
MICFIL driver, simplify probe error handling, and improve
error handling in IRQ handlers.

Link v1: 
https://lore.kernel.org/all/20261207114143.491580-1-phucduc.bui@gmail.com/

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

Compile-tested only.

Best regards,
Phuc
bui duc phuc (6):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()
  ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers

 sound/soc/fsl/fsl_micfil.c | 108 ++++++++++++++++++-------------------
 1 file changed, 51 insertions(+), 57 deletions(-)

-- 
2.43.0

