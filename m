Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993228;
	b=3TRqzbws+RP2yY+Frftt0KsNQ01SSvxIijI6kyBl49MyvIf+DvpZqqVt/kNWIvPNfQRc
	 okbPXsscMaoMgTmGl/rGKF2900Y2OW3TQBgpy66KkScvMCmApbPFplkcSFe6zTRDqDmyI
	 oCUJevrPmpouX8GlLrXnfh8wmKTUD1CfCvj4wOxXkTapAYCbMmnbtJZCSduXX67inzVjY
	 zbO0N7fA42W8/vIm+n7wF4kKzs34ucAC1nf4JlUdCKtHO6yKfwrishcBQAkcxmXhBjNBH
	 MjTp1VSFco1MlPgb2pqwtZ4D+VpK4AmYcsQY/Q6XZJS0y7wEIvZ76DdGgEsKX8n7qHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
	b=iaqoMlWqnkt9777x0NwVUqyVjJa27BPhfAT/T9UayL9fJsP86h9YP9JrmHXhmVdqV/DS
	 wvaiBI3vf3xKdErYCcwNO1LuxgqxHqi5BsQhB5w/IKwhgSMtTyMTV0AvaK0Rtwae/SZTq
	 +sHs3rjympR1LacAk5FcF2ivG4UXCCdXxLj/p4omv4CO8q9FwvUJFAFrWtFVHYaIlRGUh
	 6KNxplzSCzf1kE3bVZ4HZDGSG0JKCimAWyojebmvFQGEXKjJKIt6VeSZNIJanhf93+Co0
	 o4SGPXXxSwcRHE7R448xrEDW2eNXgRlaS08xWr2KuynqapEIYhvm92JpwXj/MGO2HEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dl8QxI5y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47149606A32D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47149606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dl8QxI5y
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce12248de51so396663a12.0
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 04:47:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993228; cv=none;
        d=google.com; s=arc-20260327;
        b=Q9IKj2I9Fn1lwC+9Zx2xRgdU/yjnoMlCTM4mDjGB6171czyG+KNyuTyu9dUABR+Cfh
         Oh2QTagj+Cl2dCvS2NPkgmPmMorMm8+jaFgFMmgHLN0Yghs52h/P6+lO2BLSdy7sKYWN
         IzW4rQWIDVi/5JNhxWavUlEZPoNsssoAhRz9KAl2OWDEn4eMdSzQw9PvrlP0QNqPbbdR
         WWHTAWGKzurAZf5+2a+jnaQo311j4iQMVwCnCCW3yYo85xeeEXWGPf3O3hgfCZOsSFRb
         J1HUOnOJg/XCaxdpncBtEXeIkLj/2ZILZ7cYnZkHFgBUOQsCYjogl4BuLywIqAsFKD28
         BaPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        fh=ntOiyHdQKfnY4MGwnqBBZFnaVGo8VwV73BELvDdO4n0=;
        b=U6ZvLAi2zifwHhEphnsan6Qh0Vc4loMpoKai+KCAEhljRllUGhNWps+RgzqPtsF5kb
         YJdBCtVYKy7f9tGfHYStXGZ+lmBbfR7994G6CN5zqw4BmOJ5bXXaLdmK1mSYtULP/nH7
         /dEmm/yzUecfbF3YqWANVcFzgaw/AM82XWrLIDvl8rpg4/Ir2E85LptHHT5dwTjw7Xjp
         ZkEeeUPSGAxUbpUWTYkvZbevY1iGYCa2v5t6MGICkPmkFCztmqMI/xbOT2P6HkWP62oj
         C4VmIz2/XfLVzbCAlPeVf8vBdaqjn0S6VdbyStUAjuxaxp45mxIe/d+wSH1/ezV91Gdk
         43tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993228; x=1797598028; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        b=dl8QxI5yJEFqvAAFBdjIcp4uOzz0Y3YIMlXe573qitUH4v3hCTtVz6nyOW/FM20UXy
         /0v9d4bpmymWYBEhvfX1Yfadg06kzebSRsM7Q+xgbwOZUu2oLOlM5exMPj3SAG4TsIN3
         /OJKFfCUoBvVhMM7SC2cU4avjAZbuJWshqeRGbX5sS1PfiAMrwSdyRxqAbL5/CBzpgT8
         VjV2DogUtQ7/KYc9enPW9USRCFtASEwC6pd79qQV1mTCd8/PYXd5DxpMNiHEeYNe0hgw
         M5WrR1kKXYNLLKbI64HqyTtIn2ISXPF6ECg7rL/7exdhmkN6Qt/TggbOKrnav+cCIiLg
         Gm/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993228; x=1797598028;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        b=czRcbUDzdHqC0Dw058tmHVkgHyDArArR3zzBj0QXYP5ltDQWhXjG6H4Xott1YPtcBJ
         DLQ/v7XQxrubyeKy13rNHCvJK9Wm9JQUudSQ+QtioVonu758rLNBO+Y6u43mCcqpgmKy
         7j7hl6gU/IJ2k6aUSVIGfREYkI330rxQ7hgsOHxwVR30n1cGiS53GxGbk1vDZPj9f+lJ
         /jMG2tibKAtAgg77UeynETmgrgCmTgwVtDm0/kPUjX7830+Yz2OrZgzDG2Uz2pLGcP3N
         NLl2KMKvgXp9n5nsVZNgjRN7zjjeKWcxU66gyGW/7vzu+i0r4qjiNYa1wi3ZHz8ZMg7e
         vWnw==
X-Forwarded-Encrypted: i=1; AL+hErGGfQM/KfcxJ7te+DGmfVq/7JbQKocKdOKUHx9Oojw+Y6Oudf6C0pp9JeujPla7ltRDPqFCGNkvQC26Uw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFq7C4LQDK4wftWylAlM8MKf2T92PspJRJe2JzKi6GDuPKp3fP8
	uqWArL+kQpN8I5qqQQR4KL0b4dC2+GJgS/te/ukaZIOqq9vRTjDmdaszkoRDiCiF+S4GL13iiuG
	VbYgHNwS28U/0a/F6rucdE4D7kz/3R/4=
X-Gm-Gg: AZFdTZfXVvoqcgNZvtPVFwCyl80l6gtCUFUH2gu/IokRXShFs2qkXQzTT+lLCCrQJco
	c+VcDBxTkvSbEYBJgWQ0WnVJUEKFunW95nNpmqlerWWB8NXUsZOjQeqlXC+U6cOkxEMqLqM/0td
	8I3AuiLPEFcdKyhaVf1dnBmWZvGlXLxRSCbuhnO8P51Xa76nlxxs88Zn0RkAzjgsVicqxk5+6II
	9nV9jeJkoEZlc3Za7SjBBkyPFm8meAvgkhpDfKb60XHeR9KkmihutU2g5RUJd+nlQOMCsVLxek3
	IxLS7LSqDEOiYe5y/nm2igqxYqCeatOc3++tG15jAqf3kP+xic4cz0bzX5wOjQ6H/JvH8hlTbjo
	j07goRg7izETV4/nwFaE5x9BTNw1Lu8CV/ckkRebI0Ry4eCqMqxmqTKywH+SzNwM/G1x74vgdv4
	fnL0aDYvIn2N0Mxz/imIgEaalG7UDZl42sFp6Ga4PpWOliTvbLbNI=
X-Received: by 2002:a17:903:3b8c:b0:2ed:fdb:b37a with SMTP id
 d9443c01a7336-2f47b58fe3amr27231335ad.4.1796993227542; Fri, 11 Dec 2026
 04:47:07 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
 <wvxnbkdpSfydRP5z9FGUhg@collabora.com> <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
In-Reply-To: <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 19:46:56 +0700
X-Gm-Features: Aa3M54pys_bMFiVEyfr7MWESJvawdlmRkjlMtg2EgS8l2-GMQAOiyvC6zGnMOe8
Message-ID: <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

>
> As this is untested and changes more behaviour than Arina's patch,
> I'd suggest taking hers as the fix for stable. Once the board arrives,
> I'll test her patch first and then send this as a proper patch on top.
>

I received the ArmSoM Sige5 board two days ago. After setting up the
testing environment,
I tested the patch on the board running Linux 7.4-rc6.

Before the patch, HCLK remained enabled even when the device was
runtime suspended,
so the clock state was not consistent with the runtime PM status.

-------------------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$
user@debian-rockchip-sige5-rk3576:~$ cat
/sys/bus/platform/devices/2a610000.sai/power/runtime_status
suspended
user@debian-rockchip-sige5-rk3576:~$ sudo cat
/sys/kernel/debug/clk/clk_summary | grep hclk_sai1
[sudo] password for user:
                hclk_sai1_8ch        1       2        0
198000000   0          0     50000      Y
2a610000.sai                    hclk
--------------------------------------------------------------------------------------------------------------------------------------------------


With the patch, HCLK is disabled when the device is runtime suspended
and enabled during playback.

-------------------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$
user@debian-rockchip-sige5-rk3576:~$ cat
/sys/bus/platform/devices/2a610000.sai/power/runtime_status
suspended
user@debian-rockchip-sige5-rk3576:~$ sudo cat
/sys/kernel/debug/clk/clk_summary | grep hclk_sai1
[sudo] password for user:
                hclk_sai1_8ch        0       1        0
198000000   0          0     50000      N
2a610000.sai                    hclk
--------------------------------------------------------------------------------------------------------------------------------------------------

The SAI has two clocks: HCLK and MCLK. MCLK appears to be shared with
other devices,
so I could not reliably verify its runtime PM behavior.

--------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:/sys/bus/platform/drivers/rockchip-sai$
sudo cat /sys/kernel/debug/clk/clk_summary | grep -Ei
'hclk_sai1|mclk_sai1'
                hclk_sai1_8ch        0       1        0
198000000   0          0     50000      N
2a610000.sai                    hclk
                mclk_sai1_8ch_src    1       1        0
12288000    0          0     50000      Y                  deviceless
                    no_connection_id
                   mclk_sai1_8ch     1       2        0
12288000    0          0     50000      Y
2a610000.sai                    mclk
                         mclk_sai1_to_io 1       1        0
12288000    0          0     50000      Y
3-0010                          no_connection_id
---------------------------------------------------------------------------------------------------------------------------------------


Playback through the onboard ES8388 codec works as expected. Unbind
and bind testing did
not reveal any clock count issues, although the sound card reported a
CPU DAI (null) not registered
warning after rebinding.

---------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$ echo 2a610000.sai | sudo tee
/sys/bus/platform/drivers/rockchip-sai/unbind
[sudo] password for user:
2a610000.sai
user@debian-rockchip-sige5-rk3576:~$ echo 2a610000.sai | sudo tee
/sys/bus/platform/drivers/rockchip-sai/bind
2a610000.sai
[ 1918.389672] asoc-simple-card es8388-sound: ASoC: CPU DAI (null) not
registered
user@debian-rockchip-sige5-rk3576:~$
---------------------------------------------------------------------------------------------

One limitation is that I could not build the kernel with CONFIG_PM=n,
so I was unable to test this configuration.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>

Best regards,
Phuc
