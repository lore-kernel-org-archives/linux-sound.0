Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850078;
	b=mekPD1tN53cudX5O0IzghpoG3o7Y5u1ZDcv2N3MCUkkz+MI3CI8tmOauiKFarhwl8S+4
	 /8q1bglyI2zSW/KL8RXaLwONhsN191yzf35ODdfHlyYZsbFtkI4zw3OOcPOuMxY+uyVyn
	 +1+ru6j8Vu8OKzWZG1n6lXPEa3ZgjgJPWoYl5uP164n1M2/hVMyaO7vgpyioqy5wMaouV
	 LwKtysYTZmmiPlf2AkJEKbVHTHSIImUIH03hs15902kGIPAkLgSUZJ9hzsWN3/lb3yONE
	 rWLgRhZolqlCVf2EbHnh+xNVdWhd+Seb1LfQzKnjuYG/NdTtFqtBO9iXXmVmmoCF1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850078;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vR3sDl8WRfqaUXgIaPfGKd2bvq+AoyGJ276l/QCuHHk=;
	b=cwqcdFvnP4vAyenNlJ1lM+qCwB1oqNyU9hQosIv7MU62dAC9oFGKZmWXD6hIjoMHHBHc
	 SVnn4VtMyQG+tSa5J5JHKiwnK28h4Vxr7vOdF+ftgmpwT8n00HKOvg5jNWnVLmJNIwPqC
	 v5hCKUy4gx+SERSkUlidC071030FuQj3IuCX/xQ7Fw8LvBN1MPr6dfiNpotSpbjm41b3j
	 5L6hemYU/cx17CU5k09rumzvvjrS0jhRHRP5nBmkunEz/SKIlps0WFnLaThUWFBIxzRuh
	 6qBQrN//k5uv0c6+RLeZl96xkkrDodL742xJPlD9CT2oQrO2g4ymwDyBy6c7CcVADxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHDqFmIy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C499D606A31A;
	Mon, 21 Dec 2026 10:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHDqFmIy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8891F000D9;
	Mon, 21 Dec 2026 10:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850078;
	bh=vR3sDl8WRfqaUXgIaPfGKd2bvq+AoyGJ276l/QCuHHk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AHDqFmIyPsRtWrp07TReibmVz2QMlIQfwG+3cyRr2hG5q8wm4TiPL5jEup8OjZolW
	 i+vdoxrtMMxquOofSjE2PECEV0lyTB81k4nGAeUii8lDJBf7AZhNVdkwz8p2HrRobj
	 UMxXI2C1eZ4QAfe4SupHmnK8f7wHL4/0tRDHtLhIIXx7g1iSrAjlEOqOSZb4Fle5g5
	 aYJ5n/9kKl5sLEGKGg9O97HFYVx3v1S+HJQMqBmr1zJGjx2RK7I5f+roYih7fGVYNG
	 XGlwWML8HJLNNpVA98x0nF1cfaJx4Mg57g9XppmujB5DXWeaNSYIQyLbOizsmKK1MP
	 hA9n4gXgCj4Tg==
Date: Mon, 21 Dec 2026 11:47:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 3/3] ASoC: dt-bindings: nau8810: List compatible and reg
 first in the example
Message-ID: <20261221-esoteric-sponge-of-perfection-8b2f2a@quoll>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
 <20261210132317.3605139-4-mehmet.fide@gmail.com>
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
In-Reply-To: <20261210132317.3605139-4-mehmet.fide@gmail.com>

On Thu, Dec 10, 2026 at 02:23:17PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> Use the usual property order in the example, as Sashiko pointed out.
> 
> Fixes: 39fc148050c7 ("ASoC: dt-bindings: nau8810: Add MCLK clock")

No bug to fix. Drop.

> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---

Please either fix entire subsystem or at least multiple codecs or no.
Dealing with this file-by-file is too much churn.

Best regards,
Krzysztof

