Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796243031;
	b=aeZP4a1t8V3fH/l544XkIW9BXDj3IOb8wEUwRbaFlboq+C5LwWZ90bvgrEQBXLBu0bwN
	 gsAdednX30EeFzqYjCmXA6WMgAs9ldfiJUbyHXf5xIT+jh3D0yyu8AbLi2HR+U92uEChP
	 et/fya1Idg1bs4Jfa52BOYavxmSud+NZjke8HUHEPYmHqlWoNomrBaeQJyEn2oOL4wcAL
	 Z355heiIqbluWN32T3oXW/+9sBmPS2sR1lfxzGKBDcx8ylmDkgvtWw84h0rSdChVsMoft
	 SIb8QsxfG/bRKy2EzgoG5KkIq2ghegbd11YO5qTo01W4D6nEfYOGep5+fFGoTx0hfzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=dvt3RtkxQKF+GmHTBmRH6GDeVtNOPeZ1SNRrk3ZZJgQ=;
	b=ostov4ktWDbBQ4P6/Nj1yh0B3abc39gdYnsOQKXlJ9FkvqD8N83XqBvjbHeRMm6qAKmO
	 TbTcrsf8Q/82vqfDgvSCROepdPNsPpdgekd6gJsB0VlX4ZnkkfiPyv2S/bhfWR5u2UdCi
	 90aaD6RFOxOmW+E1vZAtUgdKDD4jqM4fBOCn92ATTJhd6J1gN6k84lzLv977XFUb3b4Be
	 i6f+t7Nii71zlkD8pCrngcSJz3ANFthM9gxhkuLkB1+xXbnsnPwVzbhMeLm8SS+R61rGM
	 nV8S6YhU/kXexWnRztAylNlZf8SGdMtRv1AW8e3yA0HHNLsYtRb1oblFO8pAUi5owdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxXjJN0w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23030606A32C
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23030606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxXjJN0w
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4f4095a7aso122448037b3.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:23:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796243030; cv=none;
        d=google.com; s=arc-20260327;
        b=GDTZSRKsUCp8jeIJrYG/NbhxkX4VZyMQdK8CDBWQHdMDDDt+ZpFHqKYqyF143FJPy7
         WdR7kNl/FxqZZDUNfsynVRozWvrDoxBBFpOkI62DUNK922h2UCp7ZnWIyRE3rAtW+a5Z
         TwhfHujRLWOGh6GrK06uoXR5NidZcTBdZ4hrN4QjznwwHvFG8AUO7eWYffSXkwU99cgc
         c4QieU51CTgofPsxdnlgs188De5cPoM48S3iiifQSz/0dz+QukXLGugH8NurAZSm9QIw
         JdkrMiR2Ljgzndro51ZlgU5TFJJGAaJJ+QgCzU3aef6zSRsxeNqM3a8xuLmO8wBFo2lr
         T6jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=dvt3RtkxQKF+GmHTBmRH6GDeVtNOPeZ1SNRrk3ZZJgQ=;
        fh=Mwzji/o4t6KXn7TKxm/SIkIiOILj6KkeoxmhVyj6xVg=;
        b=sGKSkTP6i4xHtNZZ7bn9dIqx/9sOnBx1pN6bbd5eFAktGRaO8u8JHRhvJWKcI7g3/q
         1cSZTsxIWVqXaFccYblQPOEXF6nYX8NU58SsIF52OCB+xP9dkaki/aRCKRUm+wwjM4AY
         9CWXWC9Zcl6lX+sOCwcWmYWQnPeDwRi12aHE64e9vDTwXF/7FiMV+utzyKPPtOjmsuhH
         BLYGmAkV17xRe2GZKtLPdQW3qj9/V7JrUXz0NdOMo88Q6wi2qQ7I6J9EOna9mk9PiAd+
         9mSbKVk/iE6D8yOM/ogtGnvM6mONdarZQIYBBM2Kx4hs7BVyWgT/41N/YItjtB7WSmMP
         4T3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243030; x=1796847830; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dvt3RtkxQKF+GmHTBmRH6GDeVtNOPeZ1SNRrk3ZZJgQ=;
        b=bxXjJN0wj51O12tC2/tOX0BqyYhbhEsDSv/JlIuBbvkltC722n8Ej+9AHtsNwrPysm
         aI33CkVEhnDbbvoi6ppFWYvmUl/2nndZ7Xq/UtD4EMa/r+rmG/db7N2617CKf18RkAbf
         07hAgJsNr2vGQZn3XZF08SDctDXwvaDoFtcAqXgz+ZcJaWLM8FJj1p3ApaCnhfncH5Jz
         K78HvN3g1Y1FRy2jH/ohI9hbcW8RO7+yS0Dp6Q9TPNduvZ6XNIjw62pe3dixGpzg84Eg
         L5BvLY73raJRNBMiqXF3zr9cn4XczbTEva+b7dEfqXdLRozSh09IYTUFq7UfZXTBlnU/
         K6Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243030; x=1796847830;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dvt3RtkxQKF+GmHTBmRH6GDeVtNOPeZ1SNRrk3ZZJgQ=;
        b=GYD/XglvbwMNsQBzkvJQACMX3EO3gudpF2Er6olQWbjU7Pb0x32dK3jognEysxVCi7
         Rzfqw6odqm/RiY47IsFfAhwMAqRuO6uapUbKJbl/C/8vxe2WjYZhpTOHloDKExrEiucS
         BLOuny3/qE+DkhmSik/ca9450T/yeqzL24rKSdpzssr+RuV0i/LTjMle+RsqpJQztyS4
         gYWL+d7AMs1wP8i/bV2+qr799Frqa0jEBtT0BdtVHtQitynx9cEIVKImPobji6Q6g8zG
         PpqALgXmo7WFYhFRwClJrpeUHtkApaEmdeKaDHX5CLQMaqVhNQbsFVpAZiXiM7A7+NoS
         Dh7Q==
X-Forwarded-Encrypted: i=1; AL+hErE7HyOSsAcO0+1dz7X6FlwQWbRpA4rH/YOWm0E64sDr6If+DbTxkLpa9kWtgcwLK92xP+6DBxfB1UiTyg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9++oTkn2UmjTmhssPNSPQPLk8t2DqhkjrSq17pG9lqjZEPzwCv
	VohmVQVa43tQsTvd00lrt+xXIEBqzGxh/vqQbIr/60VXiOserVMXvSyGXrCg5bmdhkbHFdouNco
	jEf+5he8rUeukneERYweDki3QDwdTesc=
X-Gm-Gg: AZFdTZcYazd6CfnjIcfrS6X0ooP78ek9PfEPfYrAk+rxkCeV2b2cDa8mIXuT7rg5Fu1
	PBdduB+m9Pm/n5zKI7QpMF3HSXD69Vl9btOJvEEJAEM8zSWnLTItXwI1oV3C9eQzHCROTxAfzv2
	xvKJMPmRx/vHWcdL0AFkbaZ/VMBwAeq/37cN5x9Fy4ebAosEO3qxgqjn90oKuCdEq8gNINPgmBG
	AxZo11hWENXDYKUc+nh6TDgdZai3s7R2gEWt8pnv2K/IaBj+ky1HE2lPIKQ2IUTIEgjKN8NwpSE
	ngfCutPO6kg+C0mKNEaK6n2me9IDPHWrKNj9yCkYlX+oMmv5rovtHn24OhFD6lS5TNxZUlDpBlE
	sMkgnptRXl2NXN6U6oyqVZZahiMRBUlOy4Diy
X-Received: by 2002:a05:690c:dc6:b0:8b4:c9b1:ba6b with SMTP id
 00721157ae682-8b52049a0e9mr219018387b3.23.1796243030235; Wed, 02 Dec 2026
 12:23:50 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:23:49 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
In-Reply-To: <ce2dbd65-e3cd-4b22-a3b6-e0bee23341e4@kernel.org>
References: <ce2dbd65-e3cd-4b22-a3b6-e0bee23341e4@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:23:49 -0600
X-Gm-Features: Aa3M54qnRaR1ghZeZrrp-ZnIWp8oqEkdmzM4O30heJEreaohCbbEmKWtiqurzb0
Message-ID: <CA+gYdc02a2XCdQV7E2xTp1prRgEKQ5c5tmtwiLQbePdNk83GUA@mail.gmail.com>
Subject: Re: [PATCH 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Mario Limonciello <superm1@kernel.org>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mario,

Thanks for the pointer.  I read f0430838 and checked it on this platform.

The fix is already in the kernel I tested (7.3.6-arch1-2 carries it via
stable: pci_pm_init() calls acpi_pci_set_power_state() and
pci_set_full_power_state() as in the patch).  With it present, the ACP
function 0000:06:00.5 still behaves the same:

- 06:00.5 and 06:00.6 both report NoSoftRst+, so D3hot->D0 does not
  reset them;
- BAR0 stays at 0xfc580000 across pci_enable_device();
- acp6x_init() completes without the PGFSM timeout that a lost BAR
  would cause.

So the BAR-loss path does not look like what we are hitting here.

While checking this I also found that an earlier observation of mine was
wrong: the claim that the ACP block reads 0xffffffff when unused came
from /dev/mem reads.  Those return 0xffffffff for these MMIO ranges
regardless of device state - a known-good HDA register reads the same -
so it should be dropped from the analysis.

The reason the function should not be initialized is not its power
state: nothing consumes it (no consumer in ACPI, _WOV is a template that
always returns 1 on this board, the machine list does not match).
Initializing it and then gating the shared audio clock in acp6x_deinit()
is when HDA reports CORB timeouts.

Note that this v1 thread was delivered split: the submission path
rewrote the cover's Message-ID, so the patches do not thread under it.
I reposted the series as v2:

  https://lore.kernel.org/all/CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com/

Please review v2 instead of this thread.

Thanks,
MuXian
