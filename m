Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944037;
	b=ybNUTjW/oEn2tsBbjZ/bqldv/NI+/K5Qt2k98wrjL/r+K/y0cF8U+4RhIK4kgXO0rX3Y
	 /7WsSeE/tq9SlLnGL7HY+I4bUxW0BNP3pC0uZJR3zDFMxRhf71OyE6HMckZVtir/nZ9Sb
	 se3SFYBdbBZQUXaz1uJhP4ZMFxfTK2kuEVamPPxAdhcY460qYY6Ce+8ijPLlrLgZd6CVQ
	 zJJNCpU6GdLh5wi164j+WSXhWy/82mhgFBjaES10ZuEVZGFIyF22GMI+vBYAmc3iM5F4V
	 s5a9R/MkM8cmOtTfsWeGJZyNDHkPgvYftIuELetotT5ykP5O9/EwRFMLo5B5MhJVTMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=T5Stk0e7KW7/hzNPNorq9rbiHwi4qpwiKXnlyY7Y/DE=;
	b=rV4javG3DGDIHkkxQzCDeaiXhXz4VakWCLKgaFepbyz/c0zH90VlzFwHCLHHoJ0Io4Dj
	 sFfJqdcG6vMO6uAkV+PwstkBiVvm2RX1tTCQHPBQjqr05kLX4jg0UjNl/v6tuqOrjnaex
	 uWdbCYWfjeKYWdn7by+7FFfzSAlSqf2iM2l2uf0+T6sklohs6+2oFKpjmorWyL2NVc357
	 uuVLYRPK1IXrdj7nk2TBBH13m+fICOsRR3OVKxGsgE7Lz4ICdsGxbxjusQgmCl5IbG79i
	 aHpg3d2VdPWGJ23Bj2X9YD/0kZ4xTQcZVYQE9jkdCC2vHoA17/I2FpouMiJy1zRXmZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="ST3e0/e+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B03C606A690
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 09:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B03C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ST3e0/e+
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so8925772e87.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 01:20:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944036; cv=none;
        d=google.com; s=arc-20260327;
        b=NuyFsxA/0WAzb25h1dFioZluq8CebO0Reb17QLo1nEX61bxanifvEJ/KPxAaHwqyDH
         kt5D2ZAuUvDbXGPOyrIWn3Ot9WrtwMeBvR2eLJLaBrF/bgvHhOeZ/RZEWpaQS8pdjHJR
         /ytrA/TPRgB/mY3dgTTgYhGU/3cntBH1E9o9+cV8OpVak05D+G+v/Msi/Rgw2mjfMxmq
         gTIWEtBYVURYY59k2BbEudvdPNdlTrAPquoUaLSvRqDsYMc2c1Ikcl9jknIGypOguoqc
         RZla+n/QvT1s94A29XXawt7/1ry55J/AEcpMzwXH3YEymZHd+lWJf5Gl9vEGjxCnefqi
         kGNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=T5Stk0e7KW7/hzNPNorq9rbiHwi4qpwiKXnlyY7Y/DE=;
        fh=kpr3ikDI9t/iP00V5GxYhsBExhJhFddqJGY75LSRDmw=;
        b=GBZVQP6S8VPXdufVg6n560pZ3DWyYIqOPOvGHGBzcylA2yxgWPb7o3NoxsivckzAJw
         C9SJVhzFZ3LX9EZzrWMacWBYwxiT75vPerTL838YdrnaOIaBpcVWyBVNKEmvZT3RY715
         oim/Sj5/JDhjQMI2xSCYnhgpdHu9YBQ5uLX2eiIqhb1iqHhmN2hT0oebWwtPJvx0cutm
         TveHbt87YR9a+oPdntrzXvmB2WF+NI7CyXs4pzp6fxeMOEvv/C3Dxjseb2KKkQn6mLSx
         oDq/ANATZOZYWgefXwgQxqVyj5h2tI6Ly2A1wxaUE5JQDauu33W4DsXAr64j3/qUjaNj
         vJYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1795944036; x=1796548836; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5Stk0e7KW7/hzNPNorq9rbiHwi4qpwiKXnlyY7Y/DE=;
        b=ST3e0/e+/IsqgLEGF+A+SSe6ftvtKN38NarHQVmb7aXbO8U89YKOw6lCw6oChOejy0
         NmAwvicTlbElo8IFLGId10DMreJB1oalZNo0iLrN+TNQmc2Hr/jKtStMsG27P9KTGCFf
         p7PXLiFADBU6oatR3sEFYSwJgleFZRv7/kseB1JuYWiYWrigHf97tCXFYfc20O2mMZvE
         JZhfrUrGHg5gg1Rw32WKq2CTs0Vmxi5evEypmUDiPhpL/OYSN2xdEEO3tP+n5yXpCMvS
         wfhUw1KPARLCXlqIZIgNIkc4XhYqv/aW//W0tgCGe86zEhjce9ra4/L64pRqLudOWmaE
         IIfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944036; x=1796548836;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5Stk0e7KW7/hzNPNorq9rbiHwi4qpwiKXnlyY7Y/DE=;
        b=tsse9SOIfSfzGwbqk2bNqZoTDmsRnygA3/bxxJGKkLIp5/m6bYbTXBi9PmOUyHk/ot
         hB9ipm+s4yYpSXSgNuivgoRQEzhvTpAZ74gcj1atuX4LtyX6lK3QNyE2oCNt1bzXdHvL
         hYFbGPXTyzBSn5C+LpSJXn7c/uhSYAOb9ML8p4AV1VZcuCjcStXNSHi4H6Irpz5eA22e
         FoiVS7kGLt4uUaTb7aVtzSCervH+NCFnsrkmwsll86npw2dovQKs7Ld5JGZogLIgPfIp
         AgSeg5hXZQj+62KkKT2yjAZXPN9ZW8i67QXMPLde3z6d4bfECiZ6oPQWFDUUB7wibsiI
         YP2Q==
X-Gm-Message-State: APuU4Z+h74mvXNpL3pqz0g/DbtuDJu3CU9jzxzg5/AFXoQM6NBv9SmYb
	FeSFnBvrWeIjisr7tlmcf+b4j1cwbZ9ldcrGal1agwGNkqHEIjhvT1O5KlsF8azklFpo8Fcy7uE
	7lCcP+W/b4YlgBTa+XI6BrD9pIsfazBwmL7+X
X-Gm-Gg: AZFdTZd6ezcM7lBwPRpLA75rk6amgQRK9kv4JgB5C2oD1vx06RF3NwfiKJ8mHwX/nbn
	odoCw/9Q0/yg/8IxQP/hYaq9cGAaDeG/P+s5WbnN0nbF9x/rXISYVGG2Ufi3gcZTIGHgui0W6+1
	oTz5xnn+bmS3X4UEYDcpGpwl3A2iMWzhmwmx4lY8HRN1KCwZ9zUkUuQTBZzkCDw5ejUskMXqZcE
	Ie2w83YwllQ7NLRpiuE6MwBrIioruY6pgLUpy4N3CGjY5gqm/9XNjlHsAWCKyblB5XuwfLUmrTJ
	p9ExitI310R6bJGMfVstlhgDPCThDsSV8f5juq/p8r4w1pOu2nS9Bgx0+kG2/mO5sf7Sqqf+zUZ
	UriGJXN4s7L/gkxMK//ZJci9qVsZQCuo9vwpDkcEaUJfCkHc0tjDS3frRoF/P9EzpWCg8jaVoQ3
	XUsOcqJU77s7p30RxPE0L/gXPtTg==
X-Received: by 2002:a05:6512:2513:b0:5c0:307e:e114 with SMTP id
 2adb3069b0e04-5c1bc8ea5c4mr7494135e87.25.1795944035520; Sun, 29 Nov 2026
 01:20:35 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFt4o5NwqywePKrA=oj6xxxx=sa4bwywawh2AO5NdUv7tWNDpA@mail.gmail.com>
In-Reply-To: <CAFt4o5NwqywePKrA=oj6xxxx=sa4bwywawh2AO5NdUv7tWNDpA@mail.gmail.com>
From: Peter Ross <peter.r9191@googlemail.com>
Date: Sun, 29 Nov 2026 10:20:24 +0100
X-Gm-Features: Aa3M54o7LuyjKzLq_zYRu-9ugX9Tn95b0eJy8PKWOvxHRerFa3aZfhQ3R50klms
Message-ID: <CAFt4o5M_hKu1rzqA2wbUB=9VWX7XqOx-d_Z76d9e413FJ53VJA@mail.gmail.com>
Subject: Fwd: [PATCH] ALSA: hda/realtek: Add quirk for Razer Blade 18 (RZ09-0484)`
To: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The internal speakers on the Razer Blade 18 (RZ09-0484, ALC298, subsystem ID
1a58:3007) are silent because the speaker amplifiers are never initialised.
Applying the existing ALC298_FIXUP_RAZER_BLADE16_2025 fixup fixes this. It was
tested with `hda_model=1a58:300e` on kernel 7.3.3.

```diff
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@
  SND_PCI_QUIRK(0x1a58, 0x2023, "Razer Blade 16 (2025)",
ALC298_FIXUP_RAZER_BLADE16_2025),
+ SND_PCI_QUIRK(0x1a58, 0x3007, "Razer Blade 18 (RZ09-0484)",
ALC298_FIXUP_RAZER_BLADE16_2025),
  SND_PCI_QUIRK(0x1a58, 0x300e, "Razer Blade 16 (2025)",
ALC298_FIXUP_RAZER_BLADE16_2025),
```

`Signed-off-by: Peter Ross <peter.r9191@gmail.com>`
