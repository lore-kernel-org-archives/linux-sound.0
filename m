Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928453;
	b=s6Sdjn7YQpV6AWZPsxygUkKGYeNGtU/vUwbLpj5aNGurwUUtn/C4xqUMQ4H2NS3FoNN3
	 GF1RjfVMThET430emEHTqLVdlyvjuZGZXf0gWxdhgJ8xb8xCmTeVchu16Fwgwr8f5CxAl
	 sLQJNP8zpAkX31bacWpUBDxI7LrEJxJaLvnV2LQk3UwTMfy/fPXWPIoGffH5Q/J6GHMIh
	 G7dh9eFP6UwQ2dHekKP9bL2IJvX81O0YLUsRDfCeO9ZasDdfsEI8nqAQIRBVPGUNqXpPi
	 KSlNsKZAGnhVKRkSEEdyddUNpbq8XNVw9LyALVDOLYiz5j/NSBFojUI1gAtjt0wcY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928453;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZmNVPDtIHhN5dCdA5OqPllwkkdS9JDDxoLoLZKpctaY=;
	b=a9vI5kwV7zmxSl+QNSmwJPd9PQJU/ULCe++LUZ1xUUo6/wDmCl3Xsq5N0hbksct+cT56
	 LCW268wtpXiJcFkcs7sI9N6IpjYXp6l3ZSjxIU8SB0tJF5N/3+56ZnLP4FaZF7cqU7qsg
	 GgQsUaW0pzriW9Wcu83vAJLUUBLH/Nv6pSR58ZuE5FzWGsW9/P32s1r1KdKi/f9XQYeuV
	 AypWg0bBUZWRFsnY3vIuB+cPNoqupIgP3aigWnRXemvCjcPGdN6KuKUHC/9J9KDTVXOM7
	 dyIs6bXEn0Fgy6cYPqbGj65R3ktk/iu2volZZ3/Ts4vLhPObCIAQDfYZlxihDqR3I8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JTWM0I0U;
	arc=none smtp.remote-ip=95.215.58.46
Received: from mta1.migadu.com (out-46.mta1.migadu.com [95.215.58.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5841D606A335
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 18:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5841D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JTWM0I0U
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sWOPWPrJw4sE1qJV2Sz6+VnICA7AQRfF2fDmblTpUTg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796928450; v=1; x=1797533250;
 b=JTWM0I0UZn1LtbkGaGE9xytwUbzcobUKUrwPoLJq+g7qDHZ5VmhnBsy3FqDhFteMuLm6QyH6
 W2dcbiKtynfKwFXS+3q2JTVjqudaInopMLUqBVNd2JX/7VeIhTRL4Z0N43hy7sPG8sJSdwyPkMK
 opG5pDe1SYkyXWggOZBKSmrk=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d585b1ea5c02526d;
	Thu, 10 Dec 2026 18:47:30 +0000
X-Mizu-Trace-ID: d585b1ea5c02526d
X-Migadu-Flow: FLOW_OUT
Message-ID: <53704609-d54b-4d83-af71-bde735756501@linux.dev>
Date: Thu, 10 Dec 2026 19:45:54 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ASoC: tas2783-sdw: restore speaker volume and amp gain
 on resume
To: l1a Linux Kernel List <l1a-kernel@proton.me>,
 Lee Mann <leepaulmann@gmail.com>
Cc: Matthew Schwartz <matthew.schwartz@linux.dev>,
 Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>,
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Andrey Golovko <andrey.golovko@gmail.com>, linux-sound@vger.kernel.org
References: <20261209-fix-tas2783-restore-volume-on-resume-v2-1-ea24eb3c55eb@proton.me>
 <20261210071950.259669-1-leepaulmann@gmail.com>
 <52dRVTaN8MRWmIHW2X46TtRhNzBZcG6Z9g-Lbj7vbctRh19aeTUkYAwp0oSjBHnkn58sQKmEipqBTBgcFUoQFI58B3K9H-8ImjJmIbeGtMg=@proton.me>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <52dRVTaN8MRWmIHW2X46TtRhNzBZcG6Z9g-Lbj7vbctRh19aeTUkYAwp0oSjBHnkn58sQKmEipqBTBgcFUoQFI58B3K9H-8ImjJmIbeGtMg=@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Thanks for linking the earlier thread and adding Pierre-Louis and
> Matthew to Cc — I had missed that discussion before sending v1/v2.
> 
> I agree with Pierre-Louis's point about avoiding a parallel shadow
> copy of registers in the driver if we can keep regmap as the single
> source of truth instead.
> 
> Looking at the current for-linus code and the PX13 firmware binaries
> (1714-1-0x{8,B}.bin):
> 
> - fid 0 (PRAM) and fid 1 (YRAM) are bulk DSP memory blocks, while all
>   remaining blocks (fid 2..51, 1-8 bytes each, including AMP_LEVEL at
>   0x800003 and DVC_LVL at 0x80001a) target Book 0 Pages 0, 1, and
>   0xfd — all of which are already 1-byte registers in
>   tas2783_sdca_mbq_size(), and tas_regmap now has .writeable_reg and
>   .volatile_reg (unlike when b627da430357 was written).

I don't have any technical documentation to confirm all this, let's hope
TI folks chime in.

> - Because the firmware writes some Book 0 / Page 0xfd registers in a
>   specific sequence (and re-writes several registers later in the
>   table), a full regcache_sync() across all Book 0 registers after
>   tas_io_init() still looks risky unless non-control firmware
>   registers are volatile or excluded.

that's a good point that applies to more classic "Initialization Writes"
used by other drivers/devices. If specific addresses need to be written
with a specific sequence, it'd also prevent the use of regmap_sync. IIRC
we have to list all the addresses in regmap by increasing order and I
presume regmap_sync does follow this order.

That said, those initialization writes have to complete immediately, the
use of the deferred access and the Function_Busy bit are not allowed in
the SDCA spec Section 10.2.8.1. If a register access needs to be
followed by any sort of delay, it'd have to be open-coded.

> One regmap-native option that would handle both per-platform firmware
> tuning and Matthew's runtime-suspended -EBUSY case without manual
> shadow fields:
> 
> 1. Keep sdw_nwrite_no_pm() for PRAM/YRAM memory blocks and route
>    regmap-writable configuration blocks through regmap_write() during
>    firmware download. On first init (!first_hw_init), regmap learns
>    the firmware's platform-tuned AMP_LEVEL and DVC_LVL values
>    directly.

I like the idea of using the first_hw_init to extract tuned values.
I wonder though if we can avoid special-casing those two registers, and
check if any address in the 'firmware download' is part of regmap, using
something like regmap_reg_in_ranges(). The wording "including AMP_LEVEL
at 0x800003 and DVC_LVL at 0x80001a" makes me think there are other
registers that shouldn't rely on sdw_nwrite_no_pm() but regmap_write().

> 2. On subsequent uninitialized re-attach (first_hw_init == true),
>    run TAS2783_SW_RESET, firmware download, and init writes with
>    regcache_cache_bypass(true) while only dropping non-volume stale
>    cache entries (or marking non-control registers volatile), then
>    restore TAS2783_AMP_LEVEL and TAS2783_DVC_LVL back to hardware via
>    regcache_sync_region().
> 
> Pierre-Louis, TI folks: would that direction match what you have in
> mind (and can TI confirm whether AMP_LEVEL/DVC_LVL in the firmware
> files are meant as initial per-platform defaults that ALSA controls
> may override, and whether non-PRAM/YRAM blocks are safe to write
> byte-by-byte via regmap)?

If some registers in regmap are made accessible to userspace/controls,
there's still an open in my mind on when the value chosen by userspace
is restored (alsactl, etc) on a reboot.

Could it be that there's a window of time where the tuned value is used
instead of the user-specified one used at a later point, or worse that
that user-specified value is overridden on the first_hw_init.

In addition, I am not sure it's a great idea to expose OEM-tuned
registers to users. That's a sure way to blow your speakers unless you
really know what you are doing, eh?
