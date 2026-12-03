Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796285856;
	b=TPWDYAeX3snZMwmqcQgAM+1kEKdGRX6fDNH/vv3l0Tb2Lymc9R4JkDPbWsHe+xqJr4ws
	 F+gr//6H+e2itptgPJtnInreVyH1w/ysyvEDC7W1ZFVLrQfc7khIPMtQqWM9zmDQ/Abzw
	 Fe8fQ5/9EY0kDKwUdKMopu2LGh9MRLzrLjbbbkhBhq8YsGwP0qjcS7H3xFDZduBl06yz8
	 1gpFM2ga8W35PcLmi06pYRxTc8tKvNorUTpqQLQNFjBm7WJ4xHwCIpWPExeW/EJkg48ZL
	 v7VYKQOMcnWMmFSQGR+DiEt7FOBBLFNyrvIUHPlemngr2SNkbrRYv3i/Jiex18ILssw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=w/Q/ZKKgYcy/in/Dcs9cpRajvAI03LQOwi9bpovWbPo=;
	b=UGerasWQoXlsHcoyJpW/xDO+VsBPgDP5ameGpFqWqoSV/NH6TgQoGMlw4J5Zt4fLDoMt
	 R5Qfb+Vj6IGMdxCkFdrDGfw6icbAl5ShQE27QWgvdrSupKpcQ6/yoOcJmVRC7q0CsUwm9
	 QpmYMN8YkJ89FwQpUH/VhGOuuQylFZjN0IaOBEoq2S9Mn0s0Gpu9/7ReD1CTOmCmymsP/
	 LgVXnDzsjUu7NJ9xfvKc8YrxAt6TXDe01+8lKJ5dK72wNwScTLf2B6zEnkcbBJsQ1z5mB
	 lE3N7YJMzJr6m6/bm8EzNE9t/OPTb/JoREcG5yTdLpJ73TNo+hqS2XO5qZQc3uQEosA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQlVSW6u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0FC606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQlVSW6u
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67be1e468a8so13444886d50.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 00:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796285855; cv=none;
        d=google.com; s=arc-20260327;
        b=nfBq4bDbGRHUVOYfhG7StF0cjyPAzfyvAsMdzq7gk2215739drddhkkDEcIDnBPKno
         BI0VeltHe47RzAoRclERAeWpMslT8kRDe8kCiLRMcpmvRTOqiGDAC5H5Q75RqOIt36UM
         Uc6+AibMiK9lS9R3B9/WE+d/82HhTOi2EuRjXtXascafVixG1k3uhYnDV0HRAX3MkRuj
         93SLFh8yOgcXDq0O0DACDOCVyRvSP7n0qv/blVsthEQRkI1WLlB9RaNUehB+/Tvvs904
         +6mkkSwMTBUyOkcl8kdiK7Wgcgd544rEZEkK3N+DFXwc6flaSTehDDqL8g1ulw9d+dxj
         6uBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w/Q/ZKKgYcy/in/Dcs9cpRajvAI03LQOwi9bpovWbPo=;
        fh=ozl2UVnlNigH76PG7W4Qvn1vJH15I/AcrMnXCGq5Pf4=;
        b=OgFrMPVJjdzUevSy3y9I1xk+3rEFoLWODlwg3NklxACcSZ7JXejF0EKLgc4KFQNFYy
         KKMVGGNb3v1/gpeS6zRsLRD9wG+jMqEYfm93WD8bZ8h4wTi2HhP/Frpy1Wzo5nyfOHnR
         6RAau9tKYIaC3V8r8wC5RvDNJ7A0PFihiol9BrS+FAmAVqg6OTvAS9eBVYndDkjKaHsk
         lhPbrpKVcZyz01DzbQ79eLBpkvkEsZDTDay35J4PMEqGR9bKNmtKV1pHZSdTJ9Ov2Cwz
         kdC/7fDSmtBJ2CAvcv1ekk4Isua1lRkwY+1ydit9k1B3XtWg/jR7xcQ+IrnX9nV9SApz
         T2Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796285855; x=1796890655; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/Q/ZKKgYcy/in/Dcs9cpRajvAI03LQOwi9bpovWbPo=;
        b=NQlVSW6uAfXv7uPs6rMD2J6SoioMJCl6sQ3kxVbEDArwXE8lsUpqLB0Q+kwlLTAJpo
         BRON5u3exX1mP+FXhEXhMRnKccYRWHvYiY4cPizfwv3xnF0OECiH8eks68nFl/tGPPda
         IeqNlC+CdvrKFEflh8xiYBQZdYjV/6+7glaax8paRj7W3HG+Xn0tA5omjCMw4KJlOtN6
         DwTKxgvkkcf2UUzWCYFEK4i4UObVR6FBMzQMMGCqwFZERYjh2Lwjs/usUH+IZt5ltyR0
         dbi0+3v6YV8ivgW9DYSHaQ1UTHL4PUmCx+Vc3o46YJhGRadr992WVV8ZVBgEWMOv+TlM
         ARzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285855; x=1796890655;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w/Q/ZKKgYcy/in/Dcs9cpRajvAI03LQOwi9bpovWbPo=;
        b=ualDTKEzjfgyQd9f2wAlhEDuUA9iSUKbH06fV6RJZSjWDa17E0phMzxSWYFC5FBW9s
         H1FYaTsxz8fkIH3/L3ZGeaL9bvFlTJoO1UIbIxSD8edI113ex4knfkSI9UDIj+fHCeRj
         us5TtjBY/p4oXJuBGMRQc4Gd8UvS68YFnH8959FJ9VP+baGsTCMcBtDEiuWY4EEMPeVf
         2+oXyiVJVIDKNANPJgVVMldk+ukoECKTuHaUz25QWmm1RnqsQReXr5PqNvTtMFKTZdGM
         Dd56uN1Cm66IhrW2kJ6Z3Mn8tne0pbbBwwJA20AaY1ppXk5uZzT2Jukk4lf3oGGDVxgu
         CXXw==
X-Gm-Message-State: APuU4Z8d1HUyD1e/y7BaM71ssjViEoiJa4T+PONyZBPHD6aa5/a2od0D
	yA9cuPX/SPLRl9E28iwA/6CarnwHf9XPkVfOFxIQ5vBrSjgEXdh9psrZyU6GMFQMmCFkmN4qb0N
	Ol6b+RJ9xqwDX6/VbdDuixgLmT09KNUJ+t80055Q=
X-Gm-Gg: AZFdTZcZymAxrrUXMxlJFjhGPu7pnxXd5MCeqqshwJRGWZUP391uwYDNdE667FEywdp
	vg0/p4nhXhr5lRhwI/FdlIrHIbqd7shLG+IOLCP2bV23tt9+uOtWt9BNOXOkQ4gEeD7WilmgZIq
	cZhJuClmeagpyv2wbI8NqDhocCB2NzwvEN9VNE042YNJMZePvptq5WyZZChLRjFGDNuR56hmDZ6
	M0qO22eX4JnlLNRtrcogA65yHwEf3I7Aic2UngyhDseO7/9GHDfQn5rKZW+xvJsGhmA0l919Dj9
	+7ERDLso8WU3KAE9zALEdoUZodfTtgu34x8Ea6n+suux5DQdgumysDve10hDGhPJqC97/jOdATQ
	HABoQaN4kRsrc3iylYJ8xpNyYnUfLPLeiuG/yKUvtTus+8G5Xplg1FjEVqw==
X-Received: by 2002:a05:690e:1201:b0:679:941a:5b74 with SMTP id
 956f58d0204a3-67df42bb2e8mr24704994d50.9.1796285854480; Thu, 03 Dec 2026
 00:17:34 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL-UiWg5=ouP=GLGsoZov1WtuEmTMhHNpccUE9A2mu=QNVwJFA@mail.gmail.com>
In-Reply-To: <CAL-UiWg5=ouP=GLGsoZov1WtuEmTMhHNpccUE9A2mu=QNVwJFA@mail.gmail.com>
From: Vishranth Arunkumar <vishranth.ak@gmail.com>
Date: Thu, 3 Dec 2026 03:17:23 -0500
X-Gm-Features: Aa3M54pxuxO1G7q-IXsP3P4Lvgw8bFSRewFT1W2Jn006wKgIbUHSHE2cLgmlShY
Message-ID: <CAL-UiWjCjvtiWojCot=46K_jThmS5qPWzT-L-bJwWLBWcNin3g@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BBUG=5D_sof=5Fsdw=3A_MSI_Stealth_16_AI=2B_B3WH_=E2=80=94_missi?=
	=?UTF-8?Q?ng_SDCA_board_match_causes_1amp_topology_selection_and_silen?=
	=?UTF-8?Q?t_internal_speakers?=
To: alsa-devel@alsa-project.org
Cc: linux-sound@vger.kernel.org, broonie@kernel.org, 
	pierre-louis.bossart@linux.dev, yung-chuan.liao@linux.intel.com, 
	"shumingf@realtek.com" <shumingf@realtek.com>
Content-Type: multipart/mixed; boundary="00000000000045dc690661b664ed"

--00000000000045dc690661b664ed
Content-Type: text/plain; charset="UTF-8"

This corrects my earlier report. Further diagnosis shows the 1-amp
topology selection is not the cause of the silent speakers. The RT1320
amps are missing a board-specific DSP firmware file.

Note on method: I am still fairly new to Linux. As with my first
report, I used LLMs to guide the troubleshooting. DeepSeek helped with
the earlier report, and Anthropic's Claude helped with this follow-up.
The model proposed each diagnostic step and helped me interpret the
results. I ran every command myself on the affected machine, and all
output quoted below is copied from my system. The
conclusions are a working diagnosis, not an expert one, so corrections
would be appreciated. I can run any further diagnostics you need.

Summary
-------
Internal speakers are silent. Both RT1320 amps bind and power up, and
the full DAPM path is active during playback, but no sound is produced.
When the DSP firmware load is triggered, the rt1320 driver requests a
board-specific file that is not in linux-firmware:

  realtek/rt1320/rt1320_Micro-Star_Stealth_2631.1.dat

On a secondary Windows installation, the speakers worked with MSI's
factory audio driver but
went silent after Windows Update replaced it with a generic driver.
This suggests the same board-specific firmware is required there.

Hardware
--------
  sys_vendor    = Micro-Star International Co., Ltd.
  product_name  = Stealth 16 AI+ B3WH
  board_name    = MS-2631

  sdw:0:2:025d:1320:01:0   rt1320-sdca   version_id=2, dev_id=0x6981
  sdw:0:2:025d:1320:01:1   rt1320-sdca   version_id=2, dev_id=0x6981
  sdw:0:3:025d:0713:01     rt712-sdca

Software
--------
  Kernel:         7.3.5-ogc3.1.fc45.x86_64 (Bazzite/OGC build)
  SOF firmware:   2.15.0.1
  linux-firmware: 20261019-1.fc45

Machine match (unchanged from the earlier report):
  No SoundWire machine driver found for the ACPI-reported configuration
  link 2 mfg_id 0x025d part_id 0x1320 version 0x3   (x2)
  link 3 mfg_id 0x025d part_id 0x0713 version 0x3
  loading topology 0: intel/sof-ipc4-tplg/sof-sdca-1amp-id2.tplg

The headphone jack (RT712) works.

Audio path active, amps silent
------------------------------
Direct playback to hw:2,2 with PipeWire bypassed: stream RUNNING and
hw_ptr advancing, but no audible output.

During playback:
  - both amps report runtime "active"
  - all SOF widgets are On (host-copier -> gain -> mixin/mixout -> eq ->
    drc -> alh-copier.Playback-SmartAmp.0 -> "sdw amplifiers")
  - on both amps, DP1RX, FU21, PDE 23, OT23 L/R and SPOL/SPOR are On
  - RX Channel Select: rt1320-1 = L,L ; rt1320-2 = R,R
  - FU21 is at 100% and the Speaker switch is on

With dynamic debug enabled and "rt1320-1 DSP FW Update" switched on:
  rt1320_dspfw_load_code: try to load FW file
      realtek/rt1320/rt1320_Micro-Star_Stealth_2631.1.dat
  rt1320_dspfw_status, DSP FW is NOT ready. Please load DSP FW first
  Direct firmware load for realtek/rt1320/rt1320_Micro-Star_Stealth_2631.1.dat
      failed with error -2

/lib/firmware/realtek/rt1320/ contains only the generic patch files
(rt1320-patch-code-vab.bin, rt1320-patch-code-vc.bin and
rt1321-patch-code-va.bin).

Requests
--------
1. Could Realtek or MSI provide the DSP firmware, and the RAE tuning
   file if needed, for this board in linux-firmware? I can test
   candidate files.
2. Is a machine-table entry for this layout (RT713 on link 3, two RT1320
   on link 2) also needed, or would the generic SDCA path be correct once the
   firmware is present?

Updated alsa-info.sh output (including the kernel log) attached.

Thanks,
Vishranth

--00000000000045dc690661b664ed
Content-Type: application/gzip; name="alsa-info-ms2631.txt.gz"
Content-Disposition: attachment; filename="alsa-info-ms2631.txt.gz"
Content-Transfer-Encoding: base64
Content-ID: <f_mx7a5rb30>
X-Attachment-Id: f_mx7a5rb30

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
--00000000000045dc690661b664ed--
