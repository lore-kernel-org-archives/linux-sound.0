Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884936;
	b=yjHTQ0IsPKV2uY4TPfYCGH1swULl0HpEdS+vC9okejK1oH9mU07s3+6uHTaWFCYUzeWN
	 Q9WfP7GAPrgji71++h5e+0QywbW6YHBinJWsoCNguxSdgxGMkGkGMyAcosX/pD1thLn37
	 PPIfYfKZoZouC8hgD3f+MfXv1OEOgUrzOgFW/U6p8W7qAzDA3aorQc+6hjtYHYHEKFF1y
	 OrJ1tkHdj6hwq9zRwfZw1c+R0XpLDFcQ//Y468U7u9Du4XEpoM7mGXGQGYfWCzBzVHqKz
	 VW7Lpp4OHodosi3Mo4V0FdN2N32QfAfDcLLoQeNqJL/wAtlA07+rFQSr8kNjgCj3dvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884936;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Xs7Q3M5sXsSgEbgoqgzlXHqYkd/SPRe0lzJJsPEPb0=;
	b=okk5PHilIJaCnoMtkQFjNKpfS6nedEmc9eKl7F32gNtO/YU6QaJqVJPR+uHwRp6st3LA
	 DW4YSz/LS1g88XqPfVW1Lw+6FN67TDPjnzqi1VYbmdGugCxM1UrYREI2HhS9wKXK9RCE+
	 nOgZN9vbvjKxM/cq3yA6DHVFRxv7iPatPJt1NEp95wneQQIMwPCrwqh0dJ7HEa/pvXiCV
	 87K7WZ/3tes6aTX4HeNDsgNeHtENFlgdsG5ANcJ80Se84NRJug5ufVRA2wjIttq8+KsJv
	 EwF2gXnVye8mqvfMdSre1N8RoPSJ9Dy5fGKt+ZmR2rySnTnAaRqHR86K4/kroxUzdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGe+St29;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772E0606A31F;
	Sat,  2 Jan 2027 10:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGe+St29
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C76381F000C4;
	Sat,  2 Jan 2027 10:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884936;
	bh=3Xs7Q3M5sXsSgEbgoqgzlXHqYkd/SPRe0lzJJsPEPb0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kGe+St29eTnIGnFewXowjdm4a0JrwHHLN7gnh1+8mvAfYykkTTUvkfpeLuoBTCpqS
	 gcmHZjYQHiTftgHEzBemLvthOIgnBINYEUB5wZlFO0LhPCtypalXsr0XS8GE7znHvB
	 dGQjWHZgEuhnrhPFn5tDvFwgmTG660hGYnces9DplZ0sFwuOfHIdAof4Gop5RwPGEb
	 WSlgkw66J+LQODJw7FQdzG/G7xg/Wqs+2+l1GWPtLj+SWmQpdo6wrkRgNzexWsmm/I
	 KQqITEJIXosiIFONS1ZsC5nA9+4zXqvoVL0oTKhaZ2bHWnATj3rkApKfIwFAA6aqDs
	 E+a7YYJZ6rVpw==
Date: Sat, 2 Jan 2027 11:15:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Miguel Sobral Teixeira <mest2011mest@gmail.com>
Cc: devicetree@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Alexey Minnekhanov <alexeymin@minlexx.ru>, Ryan Lee <ryans.lee@maximintegrated.com>, 
	linux-sound@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Franco Ortiz <franqitto@gmail.com>, Takashi Iwai <tiwai@suse.com>
Subject: Re: [PATCH 1/5] ASoC: dt-bindings: maxim,max98925: add MAX98937
Message-ID: <20270102-demonic-cooperative-sloth-f97ed2@quoll>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
 <20270101134048.59477-2-mest2011mest@gmail.com>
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
In-Reply-To: <20270101134048.59477-2-mest2011mest@gmail.com>


On Fri, 01 Jan 2027 10:40:44 -0300, Miguel Sobral Teixeira wrote:
> From: Franco Ortiz <franqitto@gmail.com>
> 
> The MAX98937 is a close relative of the MAX98927. It has the same
> register contents, but many of them are at different addresses, so it
> is not compatible with the MAX98927.
> 
> It takes the same properties. Its PCM slot registers are at the same
> addresses as on the MAX98927, so the 0-15 slot limits apply to it too.
> 
> Signed-off-by: Franco Ortiz <franqitto@gmail.com>
> [Miguel: reworded the commit message, dropped the Assisted-by tag,
>  added the MAX98937 to the title and to the 0-15 slot limits]
> Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
> ---
>  Documentation/devicetree/bindings/sound/maxim,max98925.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




