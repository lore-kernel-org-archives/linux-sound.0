Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797748181;
	b=Z3uciFYOczWeHTwJcHql4PbTX1IIHRYj6Q0rOGoVABu1hAHFJNP5jV52H5BxeMjOlxZ5
	 JZ2QwPko93I3th6YCAmB8tTYzZ56Ww2VcDqvF/sem8V4f+aXrlpepnYN8L8/r8p7u26td
	 BPZCUwM2G2JjOF3rwALe/Dtd/cj4ApMRya+QkSu2l+fbc9OzbTAySc/1w7c8UwX6qaKGp
	 RrYJD5sPlMJh0Uw9FI54gjHYFfJmR0jnG6i5fRDRU23rINm3kT0X1m3QZyn3kzdnZc2nO
	 RiMZS1FICJF4MhV93Sbe0s+kbPOIKdk9vylKrzYruHvUP6L+D4oZcWtl+srGp6PgxWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=gz30t94pW+RJX800yQLM+tDBq+IEwKBFgZAKjNZ9Ksc=;
	b=pmfg1bafQ6oqU+HWZUmZSCWqcnbFAEc2Ju9ZSLQ6LaTzaEnR9Ph9Ey5Sx0xXdzUhKfGx
	 lJ4VN4lb1egcJeZJFg3VrQ0HGS3dUz9j+S3bFeiQe6Q/Fi17PDjEGjJwA8DNo/2JYMo9U
	 L8BLFPpoQ5MYKHgJzhGL61Jl2TjvK0HOCCe8jkzvfQ6joY80pcXb0EFhMtW9H9JwLBKVe
	 RCqEWKcAbfxi1CG/K/eTZwo6jTxSt7+pv5koPCkYBDq7b/fOoWK7nV9rGWOUc4fAbyROp
	 9inkfZJdAubnr0iYAJffsK8qZs68l2WrHsGRBV/v4yZVQtWdFHNgPxfHL7g3hfo4Ztw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gXk/H71G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511C2606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 06:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXk/H71G
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f402a5e13bso19011975ad.0
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 22:29:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797748180; cv=none;
        d=google.com; s=arc-20260327;
        b=g03lbuXNLZ8NGIY2JO/RPrXib7JhC5pQ1rjZV38dOjmmFbMnE2aG8DGFXQ610RDctz
         HisAbhMY4dFeMIkDRVOPChGTo0wWnZvxJVCcIT1cXMh2L1A1nmk5yDXQZEGcAtDiUuew
         62gk03MAdZhNiI2urSxCrY8jOntWtPp4i3/Lw0MCTPhKLWEtmraKGEf41VarSG0672tf
         zWkQ3HH3DkV4ezU0Mqn8QO2P3TjiH/n93W04uN+B11nCjU8y3AmIbfVF/p92UbVSkdyO
         4ST7bphg9GwoCHKem9wOyEbrm45b4s+tj3N9lN8P3WGySCtrEBNsy5Ok4vxs6b+wp9ce
         fvGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gz30t94pW+RJX800yQLM+tDBq+IEwKBFgZAKjNZ9Ksc=;
        fh=uVCO9svBCORoomotd3fNjMnCqZNWhkVLOWXEK8fgdYU=;
        b=pPnRMnG6g3uzwtpFR9PJcpdNu0Zocda5DjMQHdnouOXRQHFzu9NXNQJnj2PWsjSqxT
         zt03/u+yiJSLS21SyIXiMpjUR6P8uH2+rUcMIK+DvnigtPa45LlY9KC1VokFTvj9flTk
         vNdWClX/1Cq1yAX0vivmxQIRl/TOYdrA4xkHeMOozPeWs5gu1Jvr21uJP3tVVSUgZfcN
         hL/D5KOTNj0Jtr28cdw7lBskba1YvpXpkGnPTJeh+cg+5CS/tuy5JKNsUUhY6sSNdlvx
         rHFumiA0mAbzTaK8svHQoLZ/9f1z5Q9DW/+FSJJmWqkFexz0nKcM5qnKMqLOhkfcW70q
         T0cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797748180; x=1798352980; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gz30t94pW+RJX800yQLM+tDBq+IEwKBFgZAKjNZ9Ksc=;
        b=gXk/H71GpiEvpzvH+EtKzndlmTe4q6hoUufK/NqsTuY4ZaT9dQwIuylouT+HoXAYBx
         gYzArW6G3nhLtMi1pfaWHT5Rtr3W1v47yVBqNy6KIOHzQmB1DXabpWrOzp2VmLzfO7HY
         f9xBDzaj3ZytaqKpUke/C0ceXszy27yGKpQN42Nx3VH8l+zU7ravvtPsMf3d6U2vi50m
         UVYzAkw8SpveYRlJi3vRz8mcnbgPJfldtSzbZhOzqiyl+ziU4d/dNuST0wSf85Pgjcet
         8ZQk0E5Ca1bk9cft2IAoLFNjQpH5s9XGLPNiUyVKH2U5g05gXvG6yfFOZ7/gys/0AEU3
         UG9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797748180; x=1798352980;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gz30t94pW+RJX800yQLM+tDBq+IEwKBFgZAKjNZ9Ksc=;
        b=xJWzBOWsz+lj1a0iMez/7C7zT7a0NISH0Mlxe9pIrWNWiGEJsZOFweEdIiLAvSejIK
         I/wi909xNakSDAMdClOzBbE1wVL+gHVVlyLkMRzUOts8oZts6FlJR7qHXvNFFf5c0C6O
         Wj9Nb+k9IDYD4Py4NUpwxPNJGgVYxLw+WMGqfj/8jQoFOARj+/7w90QcWqzudJBW55q6
         bnFl7bSqtAU9IDLF8AJhPaKxwufFmn4FMoGwIocNNp5J9nDSlJU3XqLEg3VCwN69if5T
         y5+bCVmwlS8LjsvEkez70K8WQEMKWTb4BasdbASOhxyJKrKJc37PdWdHJCbnP4p20k5e
         NA4g==
X-Gm-Message-State: AB4q+uHh+iEkIwB+2IgxnIyaIEJX9zolyn4zpZIKAe0kIqXIWoF/x2wi
	LgK9H3mpv/2iYWJ8I2F/XDDqeHpvPoVyF16D8KR35CAsghYazJnomeRftPKEbmWL3lsQajSY52l
	ypiDgTIeDsYIe0Oh2jhThqABNUe9lV2Srk4i3MRKxKw==
X-Gm-Gg: AZFdTZc47gM9+EE4l+d8VeVudR3OLpiLxDob0sl0XqUyqAgjP+OfhQjnr/h2rgS0nd7
	/V37BIrB0fR5vcPTySw17+gBWGO4Lf/jcVA2SU/yhF8bnxPVi+fcF08fLvYEcYn3if9EsQjMdiu
	fszX3D3kNYJsqlSoDb2wD+SZp11/Xe/9yMDEgNAT9nI1ECUa2NrHkUrMtapjcGJb+U1NVtYK1B6
	ExtR7PzO+7LHG0ZvCSSbpLeH/xTLNIxsf4NlqZPx2GMjPDFn75KTo4fQJEOCYx5rEVO3WG0mYNB
	XjskCZQp/k20Lt8Juq0b62qzwBQeBnX61G97ahGYghwQlBRiFxi3ckhr57hUpFm1I47xnA2HvTg
	zs12/O7YIK+NNMjEDsZR7O5BMHjKGrS8+GQUarBLE+uWVDKnfk/HYf86twg==
X-Received: by 2002:a17:902:c40a:b0:2f6:29aa:84ce with SMTP id
 d9443c01a7336-2f629aa879fmr16707835ad.37.1797748180418; Sat, 19 Dec 2026
 22:29:40 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ibrahim Vatansever <ibrahimvatansever@gmail.com>
Date: Sun, 20 Dec 2026 09:29:29 +0300
X-Gm-Features: Aa3M54pbG6BmJUB0ElTenTWc4uNAIKVM6w--lIJPxZc3iXtk0s-T_BEAO9cRh9Q
Message-ID: <CAOpBUqjpyRfofyg6o6=EG1xCx+EnWQY+JRsYXPEJ21NtLwCi9A@mail.gmail.com>
Subject: ALSA: hda/realtek: no speaker output on HP Pavilion Power 15-cb0xx
 (ALC295, 103c:836b)
To: linux-sound@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.com>, Kailang Yang <kailang@realtek.com>
Content-Type: text/plain; charset="UTF-8"

Hello,

The internal speakers on the HP Pavilion Power Laptop 15-cb0xx produce no
sound under Linux. The stream plays normally (PCM is RUNNING and the mixer
works), but nothing comes out of the speakers. They work under Windows
with the HP/Realtek driver.

Hardware:
  System:     HP Pavilion Power Laptop 15-cb0xx (SKU 2CR74EA#AB8, board 836B)
  BIOS:       Insyde F.42 (08/16/2021)
  Controller: Intel CM238 HD Audio [8086:a171], subsystem [103c:836b]
  Codec:      Realtek ALC295, vendor_id 0x10ec0295,
              subsystem_id 0x103c836b, revision_id 0x100002
  Kernel:     7.0.0-44-generic (Ubuntu 24.04 HWE)

The quirk table has no entry for 103c:836b, so only the generic HP vendor
fallback is applied:

  snd_hda_codec_alc269 hdaudioC1D0: ALC295: picked fixup  for PCI SSID 103c:0000

Workaround that restores the speakers (tested, persistent across reboots
and S3 suspend/resume), loaded with "options snd-hda-intel patch=...":

  [codec]
  0x10ec0295 0x103c836b 0
  [model]
  alc295-hp-x360
  [verb]
  0x20 0x500 0x07
  0x20 0x400 0x7770
  0x20 0x500 0x0d
  0x20 0x400 0x3000

That is, ALC295_FIXUP_HP_X360 plus the processing coefficients
COEF 0x07 = 0x7770 and COEF 0x0d = 0x3000 on node 0x20. Applying the
"alc295-hp-x360" model alone was not enough; the speakers only started
working once the two COEF writes were added (tested at runtime with
hda-verb, then confirmed via the patch file). The COEF values look like an
external speaker amplifier enable.

With the workaround the codec is configured as:
  line_outs=2 (0x17/0x14) type:speaker, hp_outs=1 (0x21),
  Internal Mic=0x12

Could a quirk entry for SND_PCI_QUIRK(0x103c, 0x836b, ...) be added that
applies this? I am happy to test a patch and can provide alsa-info output.

Thanks,
Ibrahim Vatansever
