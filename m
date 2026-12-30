Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627047;
	b=QW0Difutec5NIF1OXm5fRLfEZMvtQ57+RBKgvrwBFM5o+qu/LmyEX8Or5BfFFDjxjJ2b
	 ghAfd1qfK9Ry6OarMarusV85RZx57LOYxkG20emNG0rpkg4urb82BhbjFJnODbRTa8yd6
	 tYvRNjshJoKV+bL91bkIRca4rt/kQmEAffoS70p7hzlb/jn+TjaLsTuEr/5p0NnrJvAxh
	 n4mEYU1WBK017KZmGjPxE1zMHotlF5q67Z55mwUzFHxAdKoStvDe1EyvwcqosJc8LF41u
	 ymJXk9E2sitqffAEAq63WpSU3intvsdr541wKYc9wJ2W/VX/Ebg4wDsa6PXzXGDllpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627047;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9CgG5t6LOGIPAC5v/TIZRw08aobTcn9EaGCj63CMdaU=;
	b=w357rcEjrv2qqt6KfvIgMnJGtB0I6SsSEC+F3g3SLin2GqNwOiZjHzrvxeP4bsy3gH6o
	 KiTdn6Aiod722IJ4lnvCTiUMsPtfOY6uMC3fmswyys9DBKx/T955kW0+95rrooq2jxbJx
	 8qi1t+5uOLOPS5eX1oirFOAdN6+2aDkPml1/xWnGX5C8GYnk2cZ2gQYkzPWr+jYmylyx4
	 goLnfjsdVNH2qB5lnCBWxpURIItjQViLs+oH2NZ3TGoiaNtwBFx7RP/ZW7y6vDnf+7/7o
	 1ZbW2V+vmPnBg5tj5OG71/21SJYFQx1WEFlBZuQcfyceD6+yBv87mJZWM120n6W/QOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhETjcyd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A70606A31F;
	Wed, 30 Dec 2026 10:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhETjcyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 528AE1F000D9;
	Wed, 30 Dec 2026 10:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627047;
	bh=9CgG5t6LOGIPAC5v/TIZRw08aobTcn9EaGCj63CMdaU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AhETjcydo1VYkaWkKyaRFLgUI9+AvRlagih3Bv+OUvgs/v4kAn4PCkjHM0R7v4xr6
	 By9tBjKpuHV1ktuN19oeGXX2wY+MmxyWNNc+Zp/wraOaW09rYR6tjsTtPmg4ymCOsq
	 Y4Yo6hjmM3XnKvAolqcDGkfSSFBUs+F/lj/6XZPj9ajgLBNOwuHz8ro9yu1m4ZNDhW
	 j34dPNNvTxyIMh4xaZTn35zNW6diOMgslAFOnby3QOIEnEZfi+rCTiyMy0EwfBKeal
	 Ui4fxoWzsMB0/OeI1QzvTLzbFmooj0kzFJClrX5PupJGjShlS88IPSlKu6j5ayBzY4
	 mr47yXfwTYH0A==
Date: Wed, 30 Dec 2026 11:37:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, 
	conor+dt@kernel.org, neil.armstrong@linaro.org, Jerome Brunet <jbrunet@baylibre.com>, 
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
Message-ID: <20261230-laughing-outgoing-trout-36cdcf@quoll>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
 <sashiko-outbox-291459@kernel.org>
 <azOxKofVyLIcSo4v@macbook.tail959722.ts.net>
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
In-Reply-To: <azOxKofVyLIcSo4v@macbook.tail959722.ts.net>

On Tue, Dec 29, 2026 at 02:31:40PM +0100, Carlo Caione wrote:
> On Tue, Dec 29, 2026 at 11:52:41 +0100, sashiko-bot@kernel.org wrote:
> 
> ...
> > [Severity: Medium]
> > Should amlogic,s7-toddr require the amlogic,axg-toddr fallback compatible?
> 
> Sashiko is right in a way here because the AXG settings can't drive the
> S7 TODDR. I added it as a fallback because the AXG sound card uses it to
> find the capture FIFOs (as it already does for G12A and SM1 though).

Yes, you should not use fallback if it is unusable for device driver
handling this binding.

Best regards,
Krzysztof

