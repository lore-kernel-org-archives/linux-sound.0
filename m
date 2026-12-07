Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612442;
	b=Y11TBqmnJggV1Y/CA48rGkkqJHCGsFVWpu7YCVdLGNPgiZivfnUeajI90mp85EPapYGF
	 WTjzABaLL2rQ4SYN6DBmpqmYG82TpfjRMRHDQGxWiYXbz0nkKiq/Lfo3SuF1ztVIR+WHt
	 zbaElb2MbUbRnWf+f3ylt3BCmH2tnfDScupnA+wC7prQCvyU7Ai5aWtl++KUN/gsFkRf3
	 VjMao1AjZ3/EEusSjKZvSEJEi7p+jR6lsP2rrDztH3iwIBdGWQr6zC2eDBNN4Yup7Wdcm
	 goqovaVCJuXGLhixePWwyOAf5pLi/tevUZiTv6jg7TUwQ8ABFzGb5kGhC3jJq7e1D1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzYelnPzjUWppunZzH2ofOAiYdjM9qaqB+SDg6FtKAw=;
	b=qIzAFzGBJRnxOf2emIb1Ln123jR7DltkoWXQxH7qhe9IAd40GCaHGeKOWZndVt6QpYEc
	 YXcnQrcjCLhdcY9lHosNMGP+4h5Ni0HmaMpd661/0r6lqM9W3AVN2w5Mzxd3Q9u80N1+r
	 KU3IB/+XXpvE5iCY1Y8YLrbw4uAmyFv3qrKAu0SIh1ljDYtU/XaOj4Du8wf6rq2oK2ZU1
	 HHpYj5Ylfuwnm6yt6vEwa7W8aeLOfukA4xsvutknqBRq2hgAgtz9OxJlpxaVq5cNg7H76
	 Vyi+LOPKOSZLY5/yokJqlS+5UMK4GIsGOFWD1hlKecX7jSpBAL7PFbZ1YCis/t+eW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBWjSSa5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15983606A321
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 03:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15983606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBWjSSa5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so16914625e9.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 19:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612440; x=1797217240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzYelnPzjUWppunZzH2ofOAiYdjM9qaqB+SDg6FtKAw=;
        b=kBWjSSa51eYUBmwTw1asnN26dtYCQj57N2ht/IvhGv9+wVzD9WopPEYi4tHa/RLNKA
         rmri9NbEE303fdqEkrNgX41YBIQYR96Waw+llm945l5YGkgMDJHeYDqLqL8T+eCT1DM/
         oI/5L7/1gYidvxM8on3CTaVA6kq8baKBSuXSd12CKBz92fZghjcVU9Hgph5Vu4378wA9
         FEvG6Vr8oyLcQEohyenXq5TfajtOALQrPXLL3T/Nzrfv10CCavx9FTUHdMeUa9RpSiew
         grL0CUCX09d7A2O/smuEDcEbJyQMBVimnjTkvQoLgV8zJxlPj4VRselKu8IEdY+q4oNk
         yf+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612440; x=1797217240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzYelnPzjUWppunZzH2ofOAiYdjM9qaqB+SDg6FtKAw=;
        b=RciuvfJd5ObI2506ie/n/bT28eqDdnQhlVCf/p6v02wY7Lnt3WYmEf/t5lOpFtQtdZ
         eI87ZxAsXjxgJxYF/IK5omZzs6YMrciUZ+TBt8BrIfTcgbSKpUmJBryFl7E96YGrfeBd
         zBIbikX2DuUiA1jira7A7Qc7MfgOrGa92vFVOYcXiR75YUcqshVU0s5GwVFo59QcmOSp
         aUpc5+QJbhV2BC60WlGgWqWv1YLYsAEYVo+YWUl1I0isnZWxEX35tJtKCxAUP+z3z553
         HA39fvw9dXZSLW++N3dZzPGI+L84vsihiZE0br4U+q4fqjmxx7RE5zQ+h4szFFYJf1S8
         XRAw==
X-Forwarded-Encrypted: i=1; AL+hErF7H8TN/Mk5lo0cul+5MaO76Kjl4kxe6ts+AT1+4YB0i43+DSmHPLAef5sfRUhEdr94Jj6OaKTqk5MMPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+HSX2M7+pDItYTIJawUvcSk+YJwSvDcET8gyDX8qAId/kM7EaN
	PIgr2MT3PfFn/YccPRpLSs8RRA5XsGzve6O/t27GGSv0IhSw5u3HBUIV
X-Gm-Gg: AZFdTZe0UrG+Pn1yR6Pe6mVJFjGM5XYDc4D8drmgQcbnHV/MumLUPwTHen0nu9XJ+xQ
	yXAtVwwOGohPeAV/DBvDpKLlO1lgb5CjZOcxkMTV6fJbkNFOI83bhx5aUGOyqcMbKKyBzMhbuAP
	2SXYJiDPgROrCfrDZCHrIl42QdD8HhT/nD+nTLgvaHep1gGm0xPU5etnz1UdjK3kC1XuW4WnO7C
	hxd9bjiaaysha6J7kDe3BbisYjmbUIobU9wJYJiSvUL68GZzGyuL19WDM8YEp+MmQGxzK7DRm/q
	FsnZOmygKo+DcD0pajzHJvw/HL8quR38sLypTJN27v/J+VtxBv/1XbBntwW/iv8O2Zb6vImSWm5
	qy9zx5TT0JDxYIjcNdWwb5uGkR3ELri1nBLwWxNMp9b2jX4EUfiajrK/23+h0PJyX90qxkzyl9g
	hsje+TZu6J3g+4QkwpBXonPk3hS4W3vFhEHwVoA5JTDcSZt7h5nvTcna7PXRTx2oqlk5GAM+I1/
	Nf5DQRFOSe1ZW7PKiBSZ88+WOKRll6Rpz+IA8i186V5z1DYtghV419kjVACwb/C1y14IV8uF1fY
	11Jy0+GpntJzfmw5HcvtVwqiFswx12CIXIDg05k3jNVqSee1yDQcdCR7+mnKtLE=
X-Received: by 2002:a05:600c:628b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bbeb8dc311mr184683265e9.14.1796612440490;
        Sun, 06 Dec 2026 19:00:40 -0800 (PST)
Received: from cachyos-x8664 ([45.90.55.201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm206779525e9.15.2026.12.06.19.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:00:40 -0800 (PST)
From: Sergio Garcia Macias <sergious234@gmail.com>
To: tiwai@suse.de
Cc: damien.dagorn29@gmail.com,
	dnaim@cachyos.org,
	habilerenturker@hotmail.com,
	kailang@realtek.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	patryk.dankow@protonmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	zhangheng@kylinos.cn
Subject: Re: [PATCH 2/2] ALSA: hda/realtek: Add mute LED support for ASUS PM3406CKA
Date: Mon,  7 Dec 2026 04:00:35 +0100
Message-ID: <20261207030035.10332-1-sergious234@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <8733v9lk3c.wl-tiwai@suse.de>
References: <8733v9lk3c.wl-tiwai@suse.de>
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

    Hi Takashi, Patryk,

    I noticed that patch 1/2 (platform/x86: asus-wmi: Add mute LED support,
    ASUS_WMI_DEVID_MUTE_LED 0x0004001C) is already in mainline, while this
    patch 2/2 does not seem to be in sound/hda/codecs/realtek/alc269.c yet.

    I backported and tested both patches on Linux 7.3.8 on another ASUS
    ExpertBook PM3406CKA (Realtek ALC294, subsystem ID 1043:1454 with
    CS35L41 I2C amps):

    - With only patch 1/2, /sys/class/leds/platform::mute appears with the
      audio-mute trigger, but does not toggle on speaker mute.
    - With patch 2/2 applied as well, both the speaker mute LED (F1) and
      the mic mute LED (F4) toggle in sync with ALSA/PipeWire, and speaker
      playback via CS35L41 continues working properly.

    Could this patch 2/2 be picked up through the sound tree now that
    patch 1/2 is already merged?

    Tested-by: Sergio Garcia Macias <sergious234@gmail.com>
