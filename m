Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820124;
	b=2OPdiDC1hPGqzVrzsoC7HuJgGtMGNZeDpFn7WkumaiWYTjpJeFcNzSV8L97i/dQi8z7a
	 2LCZ5nRiPXZIJXN2IzlJ0YIOfIoC90T0iqkkhew4hWSal0N+Nxqc9TqVkEKRDZNeDll6M
	 9aG+VA/6Y9R5sa9Dk+o+5Rs6CkXpd0rhnR6bDnRm8u8wQ7FcnWGxz64bxz7d6FdU/ddSo
	 skgl+7c5IRQigd8GGAb+gDEfOK+bYbjyPQSgeer2e1a56YMUJvS52fDS9IpvZCvI3HQFP
	 SpPGy5rWlcask7pN/S1fSHuo+4e39tO0iWj6UPVeap1lkgzNS1B+BRT5gJwH0J4QKrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uaAy2vxy+nWa3PuVcyeSjfB23vwt4Amd2PalPp1WyzY=;
	b=J97CZo4FBNxIo11yW5/tM2jguJErIoy5Mth0lGzNtBu/eAvc8UUWj1vNDhhkbVgAMOEB
	 KGGJo6E4cUAUjXH0lrNrAjS+6vinVfv2ZfX4THXDegOrKCRn6vBBDxTN2FXS2cs+Dq7YC
	 aUC3WrkGhQHY18f1fPLxUPdolArGfR86QZkCytvXrWfzfnZWbWc/1B/ooOyZLMhB3wEPI
	 YiGeR879Ts34W4x58vPFpih5I/LIspEV6++DduJZ/VqWcLaADeNXHgBUPq3l4B7kNmVXu
	 D5MMeS6Pb86UgsBtRl2nv+dmDEevU7FwmtSj3H8aGkKJVh9EEqBT1+HKteyu+JulX1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaZf5cTy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A401606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A401606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaZf5cTy
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdb684859cbso466281a12.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 04:42:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820124; cv=none;
        d=google.com; s=arc-20260327;
        b=O7evcxP7Ahxj3X3VV9Ls/mg8IbnwhffLcpf0a32FI9yekqAkQPD+PVqmV9yxjvBAX/
         QDa316BafRIz1X+jbTJvZSpwWgNTkHF9txHhKI7HjnWnQeGArx2G0wJhxFQP3MLr+CvI
         CkquHlSThmTzKO4jpJIhhoSFsSfRjflXaFxqfBnUoW+lXIEePQiNL4Nj61JwfyS4FvHr
         zKLzHF1QDP3e7rjz0Luf3FO7SVVCPNY/yjKNrk5uyowh8jJDoLceWF/fyEOK84GcTf2v
         TVH7oNrtqGcq3pJcnldo/ByAefUH2HQ/u3LlmCA+amWBbisbrfuav8SobRcEfFL42oA3
         0yhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uaAy2vxy+nWa3PuVcyeSjfB23vwt4Amd2PalPp1WyzY=;
        fh=wul9KimwwWpf5vcWklr24vBuKph3QERBEHYwkKc9nKs=;
        b=KVe4hDe3jXpv3tEg53s3t+1YD3gYdhEDaxj4weXh61p8p7Cdio/zQEHPilwPLmSg1e
         tmTWuLg34+6OHk/TBXgxw8FQhsTgRbyMSTz1lybm8dc5/V2RCx6gABAkczBGoYXdcBJ9
         No9S3Bv+MnL1H/3Aad5Osr4rFXofUIFyUdeojO8spZbZYf1qEbT9m92NI6a3qYVIw0V6
         gnm37bLFz9Ho0lOOahkvgZ0STSRFD/aFJKLwTstmmCG5JJ8ZQp8cf91wwx38F4JSMCbL
         6ToVkgmXPZwki9qjEWFkofXiVsqABjIL86p9dV4+Hdk5oE8xfhUQGTUQ4fEWPlWmMLs4
         bHyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820124; x=1797424924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uaAy2vxy+nWa3PuVcyeSjfB23vwt4Amd2PalPp1WyzY=;
        b=WaZf5cTyL72MsvEOEJKQW6r9pKIMC6V0BuzscnFGMRrKxYHjdZ0mcHXk5Hq0fCZA6t
         +YvOD+bT0IkJ9V9eyPHlN6I4p+dlhv+V9YlegjaLS2D1nL9Gb7SPkEDtMgX2t9ArEu1c
         E4TDSzNsAV3tPLJhyjObwnryZbnn4IKAckayMVZPWOhG4A+/0uPNretamwDGlWAy9NoH
         0/DvOXj1l0AwaxwVit9YFk+W0PmvnCmw85607/TqcN1/QNqMBtXUUM1ZCSxMoLbFPr+X
         tSsCqPYdiylbJuClQjA4YMI4cCgBFitg+TyZc5dfZttCDip0shWVcsmHm/1gGj/sbHsx
         wYTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820124; x=1797424924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uaAy2vxy+nWa3PuVcyeSjfB23vwt4Amd2PalPp1WyzY=;
        b=wvGeI4C7ul0WkM2xJ/j8azcu/kwGPdp/ScPzg4wvtDIbhCMcV2QRX0vmXaCMMdiB6n
         r5OasOhLeaiW2uZvl8Ze/n5j4VQ+v+0Oygtyu+3TLeR2/97zPXPOCD+qQ02mDce5RX0r
         11oqrW3wsCzY06H2tISW57adjzBYH+R2SogVjaUTihqZ6GN3Gg24Rd1OXjzMbjsx90TY
         5xBDixD7Qeo9cBHM8Ib+jN5DcFaLtBTFwLGn0Nd4siMfBKJCqs1Ui1M8ZF5wXd5xQARU
         C2prth9F4q0OUUDFFHGUuM7GdZUVRzt7qSXEFHUSF5bmGCwgEok+nHi+iNc+BPBxbikB
         sJtg==
X-Forwarded-Encrypted: i=1; AL+hErGzSlkmvPNvhvbFiX98yqNPoZpvTjW1CuTSm0EcPviQc5e9aehpEbBE5AREaJuCqtS7kxft0odH7aOHhA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2PSqkPXXQtvwDb54jcs9L+srkGapIoFV6y8fwULBN3823g1QC
	U3OuiJHym8cQ4oT1ZcKJWPCaEpPZIhIB5z3uHG6xsF8wACaki3Q8brMJ+S3ngGYmo3X0mBp28WH
	uE379IijDMiCd0opFsqwqf0F3690fOBs=
X-Gm-Gg: AZFdTZegTyF++JBoqetjvrtk9QC/s6LTHuqnIR4syG3P9omqBJH3+maPk2LCtqIM/ue
	rPAoEgGyUOm8YMFPuxBvah8R+tLS1dUZmZOLiuY97I263JAl5jQznRSQvl/eiSOO+sbCEZSkHmN
	f68IIJc+Ju7TLxcBmrXLTpoLP46JfFxf50gCSwkRsUQElIHVjoywPzn7GySHQh643DEkwdlIfxU
	qruEJo9ptDoHmAM0vc+NvveAgkXaO7iVge1/uCWtePI/ARTD+SfdcpuQhXgXFdxt5jcPuF7JiE8
	T7gfuZeCAVUEWlBQ4p6tVzLqtlzQONxGL5cw1Bbaso3wx2tWCNWRZ4vVQLScEK8BVsYTTYutyh4
	59+K+iDKM5eGTn2Sr02Qr9CejVv3syB4q9Fx7wvQIc2yIRiGLAzfr9LgCqTJaSGj4wxigrt3K8Y
	LQPQUJLCGFErFtlCgoQOyW3Xy+Tqj/YG5u2rneRCX8or+2FiMqmxg=
X-Received: by 2002:a05:6a21:400f:b0:40a:55ca:ab39 with SMTP id
 adf61e73a8af0-41c56ea0709mr3160575637.4.1796820123937; Wed, 09 Dec 2026
 04:42:03 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111315.58981-1-phucduc.bui@gmail.com> <20261208111315.58981-4-phucduc.bui@gmail.com>
 <179673440060.6344.15255639697635349480.b4-review@b4> <CAABR9nFgx8_pAj=wfsuDh7ZuSUn8_6Kzw2wuZ+g3LfHJfCS0=A@mail.gmail.com>
 <f29f1c76-4e35-4915-a4cf-bd5a86fe7f86@sirena.org.uk>
In-Reply-To: <f29f1c76-4e35-4915-a4cf-bd5a86fe7f86@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 19:41:52 +0700
X-Gm-Features: Aa3M54pM1E7jIrN-w0GIdayuojcumA2ryDIJQPZOLSg2XJ5KFvZHBp8hvF6S4po
Message-ID: <CAABR9nEGco+d2do84-T_a-WHKFSUZPUH-cNdFysonDnapH7zng@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
To: Mark Brown <broonie@kernel.org>
Cc: Oder Chiou <oder_chiou@realtek.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Support Opensource <support.opensource@diasemi.com>, Linus Walleij <linusw@kernel.org>, 
	Cezary Rojewski <cezary.rojewski@intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, amade@asmblr.net, 
	Hemanth Selam <hemanth.selam@gmail.com>, Chancel Liu <chancel.liu@nxp.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Myeonghun Pak <mhun512@gmail.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Wentao Liang <vulab@iscas.ac.cn>, Tristan Madani <tristan@talencesecurity.com>, 
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:49=E2=80=AFPM Mark Brown <broonie@kernel.org> wrot=
e:
>
> On Wed, Dec 09, 2026 at 12:06:15PM +0700, Bui Duc Phuc wrote:
>
> > Unlike wm8962, there's no IRQ path here, so checking the return value
> > of pm_runtime_set_active() and disabling the supplies on failure looks
> > sufficient to avoid leaking the regulators.
>
> > Does that sound reasonable to you for v3?
>
> Probably, yes.

Thanks for confirming.
I'll send v3 shortly with this change included.

Best regards,
Phuc
