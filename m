Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706141;
	b=TuFs0V01wxUgJjbzTwbfipTNgJQiV0zbBn5WcthTIpn4JPS/e7rFNaYt8M1uH0wlJCm5
	 Oy1taeKfHwUZgWk/i51DR4kGVHo6l8rcg/nB0keFnICmH6bhkIvz4AhtgOJ91EF5nmZ1B
	 WGl34xO8KBJM27gYMvKB79uEhpgxROhur9gpZWIwSWik9iEfC4CbsPntVru1A6gKjfL9U
	 xNNVzox0+NpCBzLQkqFMDOW5gMMyTv+o0AOVRKZLBT/XbaH4Kja/1mI6oqUS/o6nuxPkv
	 hIpa3D7SZvkmUogJGNbrww3xWLFDLMuPfX5GtRWdX5ak93foiQwomN4OzGtD7XTZu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706141;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YPCSmBsVFgnkKZW2+C8oomS8P4c+dpNdM65WqKlRuIE=;
	b=n9NaG8gOMcKcdC8BVta6hzF45FyMJDeVPXKrJ54WxNYcNlVeT6O/aDkReVvwKJHrRGWJ
	 2+9Hhtv0/oB0k3PFTgYUOB+rtkg5JLeE/pja/D5NJxyQhgKzQE+5afslGgkkHA9wdg7T8
	 hLpIzEmAXuqy7fg7VLI+72I5ES9UYhCW3a9yuKSi3K1U7+jRpnHh7+JhvDKrggTrlFD1p
	 ucq/CEY9oa1p5CWCkDjAgu03CSwUPuKo3ZNGAXVvhQGbABN9JpfXz9Tyy1dwmVJSQ5kmq
	 UJPy6ILdnnIlV6+k7A1yV9oBvA7+hMfp9Qxi97bYSSV84a2eJY9phAKaKXOgm9lQ4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWePgVmN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9D9606A31F;
	Thu, 31 Dec 2026 08:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWePgVmN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749201F000DC;
	Thu, 31 Dec 2026 08:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706141;
	bh=YPCSmBsVFgnkKZW2+C8oomS8P4c+dpNdM65WqKlRuIE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gWePgVmN0h+N1RNwODMv4KLw5P5LnJNJ4hMLJFJFm4B1ulfyqclBbGq93Y9kZe9RN
	 7ixGb4vIBgy5PgJjG0yGPv76mgO+XoZF7nIph9RjOuTsyTmOmNrVfR3VC1DJuuyeQV
	 Wo3P8T2LEtg3rCb9OfANUG1jAxA3tj1UNtJr/8ZqWg9QyTP7O7nvfKA+u2e1ZQDFl/
	 C70Ur8D1glqUlSILHZuDIQndIxHpyncCRz7YN8LvJc49+H4KmVIbYbrhiTQTpgNXQL
	 gCTl/oV2MtS/zisun0lELZHwgSRT1wFkUdU9GdVknYDDB6h7Xj2cZmVXg5yw0CBRW/
	 pzCcktKF0cHQQ==
Date: Thu, 31 Dec 2026 09:35:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v1 1/2] PENDING: dt-bindings: sound: qcom,sm8250: add
 Talos Lyra EVK sound card
Message-ID: <20261231-zealous-zippy-coucal-e4f20f@quoll>
References: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
 <20261230064553.2583087-2-karthik.s@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230064553.2583087-2-karthik.s@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 12:15:52PM +0530, Karthik S wrote:
> Add compatible string for the Talos Lyra EVK sound card to the
> qcom,sm8250 sound card bindings.

v1 and pending? What's this in such case:
https://lore.kernel.org/linux-devicetree/20261117110848.465407-1-karthik.s@oss.qualcomm.com/
? And that one was sent two or three times already, so I am asking: how
many times this is going to be sent?

Best regards,
Krzysztof

