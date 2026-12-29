Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503399;
	b=LA2VDrjH4tPTX48TtT0U7n+7gOpW+YHJpeyqU7Vr6F37BQ8hPl2+YJKqysDoSHfH4nAr
	 GejzKWduCimuTJBPX6eYYsbjjC0wIkyt53R6L9Uvmkq+qZ0bUFCyT8y1jWlyckyhIooJw
	 IOsdeMZCbu9qTGWDg2b5OH2Z3qu9tZc8uKu7Z4rIlXAw/MIE+Zlbe0XhN6WlWqTXUl2iI
	 O/XDU05ZlM/rjNtn15ju7JbnFiHIdihNa8K5KmAcM5Lq4zS4Yk5vjK7fcFzneXb4Up6Wk
	 otQmctnKvbZHsYDDGXz5ZOrHAek/4CqqDI7uuG230BP9nO7TNsXoinNLOgC8vjGKKyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=43LAn1/pv/DQJs2N6gHuGR3/UMBRZcPQdeyfCjLopaw=;
	b=ghHG/B8M5SAHIdA3eyAxgS9V8jtvhUBLWZRTHmAsUpza1sWQ1pdbSxjNpZOnjY56oj1q
	 2dyXy//527scTukkLYHT/wnaBok8FL215+AHjrGndifxeDLhnuzjEpUROSDPPPy98ZQav
	 ew5GNOUxn1h3h8vxJRd5xlvuk5QUDEcQNwi9A0Rm8E5VCJGvSii7g1ABaof12x+DfJBu5
	 lOFszUWNRNGhXR1Xy4GVcIAxX5rGroymua8j8WaXpkebbqIfQS3rwVh6NLEXsvZo1gNjv
	 XQy633TUec/mm8FT34TtLegS6TcvlJVCEBl/nPwaaAoTP3863b6r831QnuzLmXPTXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzyMR85A;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C4B606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 00:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzyMR85A
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso4257565e0c.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 16:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503398; x=1799108198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=43LAn1/pv/DQJs2N6gHuGR3/UMBRZcPQdeyfCjLopaw=;
        b=DzyMR85AVG3Ee6fR6gpnwlQdseAuh3ANRbs2IYekOUyI8GcgqgMukQutxwBWdlfo6N
         j4Eago3B9USWZ06Oqk1LWSOdPsO464dSk9F1pr7IqxpZMEtDFb3w+FybgOWXVs3TJLx7
         A63jYciO8Pq7hXoWDGqJedzXCvtg1ByBS75LCWibcaB6aYR1NUwByqyyNsqXnBfacpEt
         LdihK+PKvEkRBtIFMLy33Z2jMGPUZaDdctuDrskmhvPFTzX4DbgdZhgYpH7RM7voCmFB
         BlkVobX+izaaFRC6rNdhRqx/7LSZ2zaZM+r88SecdRKN9bTpS7UaXzQB7XRdEHdBi2Uv
         c5Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503398; x=1799108198;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43LAn1/pv/DQJs2N6gHuGR3/UMBRZcPQdeyfCjLopaw=;
        b=D+i0/1EZCbZBsTJtpja71KfFOJ3tnRJw3KiRJTCexKnql1PmCOuxhRECqKKvHIzABY
         2f1ocoERBA/hBisbO1C46wz+SoPEwTlR2+P4kgKWDbbNAjg0i4q0TKinOstNXngqfaDB
         3GbPniI+TxmrY59XBvOOdz8VBcZKxsqN7YlrWcRx1eBHD+R0uDaNg5+2o+G90mZeLmTN
         erwcRLKH+9uKUc24lOYxBcZc8IbWF0CL1y12tlAowjwYIR3YfBQWvsJFSYcGGIe0ELUh
         qWVJ22qHExI7pa1Ka7fybIxRnvZKLAvGaG7ZDZztXqQ+t/8ELoGAL+6jShdnkF5DMPVM
         EdwQ==
X-Gm-Message-State: AB4q+uEMOxPFYLlCgqeoyALfn6oDINysxOQ/iGqSF7+6n41z+9QpIKzA
	lGTwvewUxC5s4w7KCORbzkQYZ9C5zfI/ytKjVwHrwtI3N+VforFuNrGW
X-Gm-Gg: AZFdTZeUbtwgfRJ2hvsBNQ19lx0t8wauRvWshp7+hD0jZYH3UPno9zhQa32vdaRv0wi
	ToQ7M3zFB9UsUMn07oSy6gTsKT0kRAoYOSlLfrMhjDJixYC7ERoA9jWqmjEgW8p56EQgZ3Tzx3K
	CEpOINNjdwL9YwFY4jYuFtTNWGb2vTu3J0bSrbHsOYGwyLAB3muy3FTOyxpKZ+XCy2SPw5RgTf+
	3ri/KhNT4RHKVFEMURpaf3Gs7M2Q9YbY/L0PAQFJExt/cLtjkNEvIo235o4LRita2sQmZn+y7aS
	RBt3i+zF4GZ1QW1CIdNoIgfah4KyF1at0tgiL2pNiVpIJSEqAi652R1H/R1BHIMgMq2Yw0mpTXE
	WTP1Ai0hEhXlw4dmWYruZEd3sEzeGob3Y+gHGpH3FpORo+hKszo/3EB0TPxDGIM9igeZ9CuZwnA
	Ky2eOWQDBGODXtgzIoE/dxlSf/yJoilwzErqSuj01mSY7ofe64wGfAhiQ2bmLvZdaBkIfLs1eK9
	GIThLVZlx9/nLCQAGuuHfsfM1gUdOTp1VXGlZB7TLG3kDlYOr3fqonMywVz+tAgGFRAnrCcA7f1
	0/8cOr5y+Ue6J1IG3YWXGniQRppjF3IZ/+LQpKw4Sr4sAxLod/qQmfcEaMMo/vcvP0Mv1W4gB/f
	nwjt8BxJSfSqNYqw/URTbp6rFN5MN9Q==
X-Received: by 2002:ac5:ca81:0:b0:5f2:cea:be78 with SMTP id 71dfb90a1353d-5f20ceabf86mr1950697e0c.5.1798503398372;
        Mon, 28 Dec 2026 16:16:38 -0800 (PST)
Received: from localhost.localdomain ([188.241.177.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8e6543esm8877625e0c.0.2026.12.28.16.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:37 -0800 (PST)
From: Augusto Cesar Perin <augustocesarperin@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Augusto Cesar Perin <augustocesarperin@gmail.com>,
	=?UTF-8?q?=D0=9F=D0=B0=D0=B2=D0=B5=D0=BB=20=D0=A4=D1=80=D0=B0=D1=81=D1=8B=D0=BD?= <frasyn.pashka@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Add headset mic quirk for ARDOR GAMING NP5x_60_7x_RNx1
Date: Mon, 28 Dec 2026 21:16:29 -0300
Message-ID: <20261229001629.519-1-augustocesarperin@gmail.com>
X-Mailer: git-send-email 2.48.1.windows.1
In-Reply-To: <33edcc87-cb85-4d68-9987-6aa2658070ec@gmail.com>
References: <33edcc87-cb85-4d68-9987-6aa2658070ec@gmail.com>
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

The combo jack of the Clevo-based ARDOR GAMING NP5x_60_7x_RNx1 (ALC256,
SSID 1558:a550) detects headphones, but the headset mic does not work,
because the BIOS leaves pin 0x19 unconfigured (0x411111f0).

Other Clevo models with this codec already use
ALC256_FIXUP_SYSTEM76_MIC_NO_PRESENCE, which configures this pin as a
headset mic.  The reporter selected that fixup by booting with
snd_hda_intel.model=1558:5630 and confirmed that the headset mic works.

Add a quirk entry so that it works without the model option.

Reported-by: Павел Фрасын <frasyn.pashka@gmail.com>
Closes: https://lore.kernel.org/linux-sound/33edcc87-cb85-4d68-9987-6aa2658070ec@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Augusto Cesar Perin <augustocesarperin@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343eaebd..b4814b82183f 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8772,6 +8772,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1558, 0x961d, "Clevo N960S[CDF]", ALC293_FIXUP_SYSTEM76_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1558, 0x971d, "Clevo N970T[CDF]", ALC293_FIXUP_SYSTEM76_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1558, 0xa500, "Clevo NL5[03]RU", ALC293_FIXUP_SYSTEM76_MIC_NO_PRESENCE),
+	SND_PCI_QUIRK(0x1558, 0xa550, "Clevo NP5x_60_7x_RNx1", ALC256_FIXUP_SYSTEM76_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1558, 0xa554, "VAIO VJFH52", ALC269_FIXUP_VAIO_VJFH52_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1558, 0xa559, "VAIO RPL", ALC256_FIXUP_VAIO_RPL_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1558, 0xa600, "Clevo NL50NU", ALC293_FIXUP_SYSTEM76_MIC_NO_PRESENCE),

base-commit: e98de5351ed1f153c653cd434b09554201607764
-- 
2.98.0

