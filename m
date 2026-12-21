Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849950;
	b=VuJqR9/SGh09K9cWuwP0AFYyTpLhAj0nIavdXaSNErwybXxhsPS15qiOmhPYvqS/soot
	 dnXn6k1+pWupUBPual6EJY1BnmEVXtARMV/jmyaeKWCrqOxUSlD6Gnh6zmxIq3yhAcoG9
	 jhoNZk4MCWd2EMvwGmvA7IVIQqmk2liFC9GmTwEiJU6YwIh41Btzro25LDs3E1sg2x8Jq
	 uYv/2se9pi6FwFiX0/ZPBqDtFAQQnZpyjehGsGj1DG5iwj2EVBfp8ZvFPgWSiayNBSBah
	 xSpS73y3OizyM8DO/1JBmKqSCWs0Rt1ipyDVJDgre3c+88DMIelSaL6loWQsOXRuYvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849950;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FWkRZBqVlPNbXP448TV4zjeKWkGjKd4+g7ABHhOysNs=;
	b=AjOVe0aI6gd2VZJG6XEIuGBc0wr5LJubX683v2mhuffX6R9NV6Ebm/Q1j2XZ2zYG1tWv
	 4xNnaZmwp5fm6TteNKwDz8rRdAb7DNTKjfGV6VBIcMkvSqJD1C5usPjLg0UU5iYyBhxK0
	 lHq0hL8//TJ0kKFuYzUwIX/dR13DRZYE2L/1y9SRnGvnH3BVW08hIjmPccjpGEW9umq+X
	 vXPvKEXaX8YbuDu09SDZEPMyr6ZFfHSmxHNHHHStbSZSXAk3psBD3R/OFM9LfLT9d4+4L
	 C1nneJ/8X/jlLuTFFgtxMVz//sIq64/551q6iPymv3zjTV7lJzhmy3a3+S5Yweuu7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcFs8quR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4E1606A334;
	Mon, 21 Dec 2026 10:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcFs8quR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA8F1F000D9;
	Mon, 21 Dec 2026 10:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849950;
	bh=FWkRZBqVlPNbXP448TV4zjeKWkGjKd4+g7ABHhOysNs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gcFs8quRJbP1tuXzZXtGgLYCjpb+v+GQWRhqxtp7ruZGLuCMiTypKWGcZ2a8tL8So
	 v4qDSx789WU2vNYx0wZiWZq9lTXd4Bnsb/NzezpuoH/XXoAYBS8LrQPtcJdtUKjQsP
	 ONehKmdv+Xg3FDbfzIE/wGM02CEsrpKqmI+uuwfRjpqh+/BPgBhFlfMMClLKyJb2gR
	 43BpeQ2gQ4JVdqpchtUvo81vclNbh44jCKcc+V22I8/gITqDaT8osK34tnjwqVc+ky
	 pQM0RttvIvkG55YKblyuO7RIvxWiKha0owk1IKKw71Y6zRc09E/jgVWSg3iX21p7O7
	 csQEIHznGNGdA==
Date: Mon, 21 Dec 2026 11:45:46 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: David Rhodes <david.rhodes@cirrus.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: cirrus,cs35l35: Convert to
 dtschema
Message-ID: <20261221-hairy-amusing-ostrich-a58cc0@quoll>
References: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
 <20261210-cs35l35-yaml-bindings-v1-1-cbfa4f687c12@proton.me>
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
In-Reply-To: <20261210-cs35l35-yaml-bindings-v1-1-cbfa4f687c12@proton.me>

On Thu, Dec 10, 2026 at 03:23:25AM +0100, Devon Openheim wrote:
> Convert the Cirrus Logic CS35L35 Boosted Speaker Amplifier
> devicetree binding from txt to DT schema format.
> 
> Fix discrepancies between the old txt binding and
> sound/soc/codecs/cs35l35.c while converting:
> - Rename cirrus,bst-pdn-fet-on to cirrus,boost-pdn-fet-on, as
>   read by the driver.
> - Fix the example cirrus,classh-headroom-millivolt to
>   cirrus,classh-headroom, as read by the driver.
> - Fix the example cirrus,imon array to 4 bytes, as the driver
>   reads 4 bytes (depth, location, frame and ADC scale).
> - Add #sound-dai-cells to the binding and example.
> 
> The Class H property ranges are derived from the register
> masks in cs35l35.h.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>

Feedback from Sashiko looks reasonable and I do not see it being
responded to. Dropping from DT Patchwork.

Best regards,
Krzysztof

