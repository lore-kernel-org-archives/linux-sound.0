Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324643;
	b=D/jEWHREuF28EHgv8sNrSQS8z5B9KTmkZyc/bzteK4xDk57WAkeds+66WC18CNmbf7cg
	 UGRFxigHWQDX/WtfnHSRIjNy2qY6TaJR5yUlZ/16CC9m4cU/sOqIri41FuSIz7e16JDHk
	 Vd8GKhUTgnRNXxg5ARbg2AX26Q0V5LoPj0xO4duvUtVmQIAYL2YX7t/QV4mbCUkB5yGYE
	 ZQ7lHL0V0NMGIsoH1ZhYdXger60WWWrP4yyO2/Ea6VMaRe76XemAFCNZR/FMnGUP0ujSK
	 q0Q44rAaLP43SFbiV7ZJsPvuFlIxzZjYSJeIFyep0xDcR1tNjnmaEKYzpAbrl7imglg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324643;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=hdU7zOZA5ANmIeHcKCYcS+61MgYVbSR5IC4qUpqUUyA=;
	b=aDXaRJiCOtz0ndssNUORq3FJ7+mEm2bSA0zgIMnL4j0Nhb0p2DOT7YVdRvlIpVF1muMj
	 +nQnhdL/Gug7Y7JamvXV92fD2rXFTvANQZ1gdkvak8JKuli09L9PKbveKBb6Ayq3qIlfU
	 fiiZ+BrAU/KBfGiY+cjAhwuYnskpmZbw7PQgAYEf6ov8v/Bowe0irzPVPsxkW2dLD/2v6
	 ozN1ZaSNzKApQSIuoJugkRAPOeZnjNYxEmCf3nkXSnMtFE8G0FsTJe14t0TGXD1CE/VEl
	 II1NZm9z3YFcCakRHCZbAqzFrrpgkjMBMON4h8qQsY7dzQX33gQK5imTPSTGzct8i+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqmyqL46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B86606A32C
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 08:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqmyqL46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9C41F00936;
	Tue, 15 Dec 2026 08:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324643;
	bh=hdU7zOZA5ANmIeHcKCYcS+61MgYVbSR5IC4qUpqUUyA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kqmyqL46aQIWLlxcAZ+Zf6Mhv2KhbPMRKojP8x3cwnFndy8fDI/KvKIqYYRT2odrj
	 zj7w1osd/1MYocB2KiKkr9UCHp28H+eSqi2Sv68c1w+QQf12GU3k2yrCgPH7KMjdC6
	 RpCbn8xkbKcAJcjAeT9t/UTVCzs6ezH4vDwWbgBj+DNdp93jHhhSVX6ttJD4BUo2vF
	 t0QLQ6SRWoE1sYwjdf9g7Z/DA3lP9XlN2JV8Q+rnkksjsCQzDTs4IDc1CnJzi0ymSj
	 XjZzRmqQbOOVyO3bxYnHFae68r9xbbU8T+Zyjh4wPtExvS86BYvihcIjc/9NAHx43k
	 EpLu4jSsh3imw==
From: Vinod Koul <vkoul@kernel.org>
To: yung-chuan.liao@linux.intel.com, Otto Corley <otto.corleyiv@gmail.com>
Cc: pierre-louis.bossart@linux.dev, linux-sound@vger.kernel.org
In-Reply-To: <CAMfySaFu-fppGfQL8P47P=Xo5MQaXXREkzQUa5J2CbOu5oTvjA@mail.gmail.com>
References: <CAMfySaFu-fppGfQL8P47P=Xo5MQaXXREkzQUa5J2CbOu5oTvjA@mail.gmail.com>
Subject: Re: [PATCH] soundwire: dmi-quirks: add ADR remap for Surface
 Laptop 7 (Intel, SKU 2108)
Message-Id: <179732464139.204293.4396603433200471072.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 14:20:41 +0530
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Fri, 11 Dec 2026 18:30:12 -0500, Otto Corley wrote:
> The Microsoft Surface Laptop 7th Edition with Intel (SKU
> Surface_Laptop_7th_Edition_With_Intel_For_Business_2108) describes its
> single physical RT1320 amplifier twice on link 0, as two _ADR entries
> differing only in SDCA class id and sharing the same unique id. Only
> the class 1 entry enumerates; the class 0 entry is a ghost whose
> SmartMic endpoint collides with the real one, so sof_sdw fails to
> probe with a duplicate SDW0-Capture-SmartMic stream (-EEXIST) and no
> sound card registers.
> 
> [...]

Applied, thanks!

[1/1] soundwire: dmi-quirks: add ADR remap for Surface Laptop 7 (Intel, SKU 2108)
      commit: ae81ab65461ce4addf63950991e3f24e80604a63

Best regards,
-- 
~Vinod


