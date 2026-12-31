Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699488;
	b=mt7OhC/gh0FcTbaJK7HwOX/A3/7rrAOwlNRxwPu/6ciC8zqLIBvuJCXAUJOlG5j3sez/
	 Irm8qtgIcxjUts/NrI2AO5i4mNDrgdHnEpsvbI0wW5ImjXI298AOi7RUFkejBR2qixujZ
	 p/oIKsc+W8G/z7UxAMYANBbVHvreux0xTdcoFSLmN1xvCPcVA6WeNr4Ie8GnqyFZl4J52
	 tDUAhJBMADofJhS1BkiAkx+KI3ZfZoKRcaByRQxgwkEpPE00RbngJz0i08rAXUoM9+QWx
	 Ze3BkI9wOD+IiwBVAqpDLc9yeUw1rLpybdzMxrePkIzQxXY2qecCd4pykSxAapQ/YGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3lCZrKso9jFbu4ZOcnn/DcHrD0PkeNiv/MdlEgTQbpo=;
	b=EdStzkiB2UiL4y9Bm0y/JK4I2GpTa0c8sEQijWu6NzNsHyFT3zfwEwFPa6Ww+X/gX5Ii
	 nYSLBF+y7doSYviXZkTVcataxhHwah68u8+cI4+SMGSjlSpeb3YuGx+LGLw6049txuO57
	 CdBUOBQecuTxyY6gd77sZV/xoFYNXuUFsTedaVvmtkKNNWu+DOE4KFxDYXCAmUXvV/e+l
	 i9Jvo62TJQnV7Sd3/2t+lr1wfnmJwBS6u5cRkbmXJb3yBJYyLfTV5M9Fir+vxVmD9tXyF
	 rjh0DnEkikSZP/ljz4A7qbPYIhm8FZvGG5nF4SPrS9DmK+1uuiHg12GDTU5fIX9p24w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfr1XrHJ;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F4D606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 06:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfr1XrHJ
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2929676a91.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 22:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798699488; x=1799304288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3lCZrKso9jFbu4ZOcnn/DcHrD0PkeNiv/MdlEgTQbpo=;
        b=qfr1XrHJRY7FWz0pMGWs+Ms8GH0IGTBK2PMJXuZPiKp2sV6eND80ISjNS6Jjgnf4JU
         qpENGx4sR2CNSwhOe11GXp7421EI3nYEeHbr6dsTkwQAJJkN+72IsHBR566BHriCLZjf
         mdAHYh22ja4bcXap/hgf8YoRj8ft3XfMs+YV5whuVn1qogALkID8X++umNbJkIDkkKJE
         cC8wCkY6/Zy8z1RyFGpnddz7i7eVJERR3sB944pljchGRsmb+hTNPjGwde4sy+rCXD7O
         spIlkdu2Cu+Z5Xh7hGBLGTOY1EJ+ReMDtUTZiTB6IV71PGmo1sE00zt0KDVCn5Z58qsC
         Gqcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699488; x=1799304288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lCZrKso9jFbu4ZOcnn/DcHrD0PkeNiv/MdlEgTQbpo=;
        b=vOJ5u1jlSQs0qHVjf+aBfCMog+JzbdsmAimEKe2ffLr/WJo4ebUSRrzOul5FsIKcd6
         lNoSg4UeouHdG4RksfKzn9Y0vQyvcr51KqWEnfyWeKOawDYzHMWejfEv3hNhmYRmU6dQ
         T/EJnLwSCh+ZydSaLi/NKMqTcAA/+UxJfK1zpCo0eoXcqT6Iv7n8A3GoL7V9gh28HBPZ
         8b8q1ub8wSlQv6wOMpEFSSUS7VztQNnr1upnNoYvqbbH3P3rpDgd3gJ2YdTg4CMNWp5H
         2EK3bgD4w5ActG+iL78/L07wEB2ow1BAncV2+qFBTWmUOImQ6ohCDVB0vMpXI+U7A3HO
         jCqg==
X-Gm-Message-State: AB4q+uFqFP/YYZTzP1FSxXTu+9WXFRpq7bwfH2XbkZG+b4f7XJsWPw38
	2WWDF5KalsM8T5BPSGoNTYdef6021tfDD3q5uqyWu5rQtxmXSC2Us3G7Eq5nBos9bao=
X-Gm-Gg: AZFdTZca0A5x5o8uZzADoYajB2cyNh/l+iFkVhr8Zt9j3n01/YMYDeEPEycSLw9l+cv
	yAyqHdoaXy4pruMNHerzrg8sot54OzlBlPvSb0XcsevRjrpAWYA5LmS1X2YpMcHp7OEiz+ZGEND
	Tm6iP9X03y26WEuPxl+dPwao/jAJy9fq6PoJyRNSmeTKOipJHexIGJIxMXCRDFle+zfgujnAtU3
	08oP2V+fRosdKPJoy70mdWgRE5zxai7NpmBxHGEY9fojJ06xGF2MaiZJk4VZ/2hua2voMbrjSEg
	RUsS3jIDbx+IdHXczanLZb4p3WFbZGg5lss73jTiHIDHtb6Mv2wGXgKYoUe4e3qYJ4UxJpOyspM
	VJjiulvMv5FfWunXccUSCMfx7wuAEA+x/UWmOE14V4Ep1YWzoJ9JNRfPORQFQ2DpqE091Twe7Qo
	v8BLDIWcLVJZ/c3ALeOwlizVRVUy5JdxEupb3nipryiuoYxasFb5H0Y3UjG/9PK+f2LKRLTKRNi
	Ax1ttKT2JDxSImAjYMbWjC1KPY5KehJt3ZZUbJbNoxdNc29n1ofzoPjcnmEycb5NH1fgskATEfP
	8Yul8pkuiEx3bDiLkodm6W1VuShEaUmD/rl7R8IEfQ/xIJ2gxWTWHk0=
X-Received: by 2002:a17:90b:17c9:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bbbb7d387fmr20754389a91.38.1798699487542;
        Wed, 30 Dec 2026 22:44:47 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm13420057a91.7.2026.12.30.22.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:44:47 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hdspm: Hold the lock for changes of the control register
Date: Thu, 31 Dec 2026 14:44:42 +0800
Message-Id: <20261231064442.756964-1-ginger.jzllee@gmail.com>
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

hdspm->control_register is typically protected by hdspm->lock, as in
snd_hdspm_midi_input_read() or snd_hdspm_midi_input_trigger().
However, the switch of register bits at the end of snd_hdspm_hw_params()
do not hold the lock:

  CPU0 snd_hdspm_hw_params()        CPU1 a mixer control or the MIDI work
  tmp = hdspm->control_register
                                    spin_lock(&hdspm->lock)
                                    hdspm->control_register |= ..
                                    hdspm_write(..)
                                    spin_unlock(&hdspm->lock)
  hdspm->control_register = tmp | HDSPe_FLOAT_FORMAT
  hdspm_write(..)                   -> the change of CPU1 is lost

Take the lock when changing flags bits.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: 0dca1793063c ("ALSA: hdspm - Add support for RME RayDAT and AIO")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 sound/pci/rme9652/hdspm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/pci/rme9652/hdspm.c b/sound/pci/rme9652/hdspm.c
--- a/sound/pci/rme9652/hdspm.c
+++ b/sound/pci/rme9652/hdspm.c
@@ -5583,6 +5586,8 @@ static int snd_hdspm_hw_params(struct snd_pcm_substream *substream,
 	}
 
 
+	guard(spinlock_irq)(&hdspm->lock);
+
 	/* Switch to native float format if requested */
 	if (SNDRV_PCM_FORMAT_FLOAT_LE == params_format(params)) {
 		if (!(hdspm->control_register & HDSPe_FLOAT_FORMAT))
--
2.46.0
