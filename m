Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813373;
	b=uDx4JgRyLDFFP/dgPJaVXUXfYXhRS3J6apEug561JuAbss59ZXx4RbO/zsG/HA2bITJp
	 9f47RYz1VcfrSSUjI6LF656GUHpVUYBwPot+4Bx8SYzzCZHK3gTrjBYyeRZNKdk+iv3e7
	 MZafmfYxkpUAGQb6u/NX44H1yGYx4awU+HzoLjlakpm3KYm7BxxHMcls9i0wPUOytd2pW
	 iVsn1HHujLhM4z7LuAlZTMU29zEi2Hhz5vcjpa+Bm7s1czEqZddJOaS9XLOQU7erJB+Ty
	 IHnFYTnu/ieXSFogrZDvGJsmACvbB8RbOfuQO9R0JSZhNdqak7LusIcS+1yx/vw+SAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813373;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Og9x6OcCJ0K+xBs4Xu8B/GfvXVUDw9xqJkYbd5WgztA=;
	b=zb0w9pzpYevQ+GX0WbuhUgppnzvOS9eAY5iEN4LlQAJeOOaWtcZU9cXctT7K3p3mP+Ry
	 aFjsQ2QpcBr1xxU58Dyr5nIuTrleYx1ucgqn6V6+oWRKtq8+/g4E2oTV8F2dju+AhOs5D
	 mo+BU43EFcgEoHiSLAcIcfTawf0Myz2Y1JbyxvNdiV3qTsnllp7N7X+smpOcxfG7eMIaY
	 TnJSZalm5g4xNGWQNGjqB2NstOvObTNxPO9D7z642iSocTExF9DLzMdMN7jDju577nkjO
	 TsZfWhin5X6dtiwETnuLMyNGDr/2fisXEhhASkU1DIxPmJdszcMlJu82uyhGsZBAqzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZiZnYxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6435606A32F;
	Wed,  9 Dec 2026 10:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZiZnYxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5ECC1F0092B;
	Wed,  9 Dec 2026 10:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813373;
	bh=Og9x6OcCJ0K+xBs4Xu8B/GfvXVUDw9xqJkYbd5WgztA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bZiZnYxi1D0s3Dp9H15sBP0OlqpBjb2/MLgZjDyvEpIKpOmu6iMM6viDMiR+U9nCt
	 ZRHHwBBbu3K33G97zOFqDgco7U2+1tkJx8yGdqoP2YXDB9msicNYXeSkp81LF4inzH
	 rP3y3c19SsVTQQt/dhGYG0V7+yUibaaNIE1EqME9iuMigWabuE0aL5/T6K4zMzlRKW
	 p2n96ku2hzv+XH3C67SocERpQiz+6zDCRrxCA45VYlpBG2RajFZaEVnDNh0GZHlB2i
	 duo3LijF4LMoji/fA97EjrcG/fbMeSH5ED0QdG/59flsckNv6YkhAURD8CtXgvwLan
	 2CFMuzf244axQ==
Date: Wed, 9 Dec 2026 10:49:29 +0000
From: Lee Jones <lee@kernel.org>
To: vkoul@kernel.org, Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
Subject: Re: [PATCH v3 0/2] Add SoundWire detach helper
Message-ID: <20261209104929.GI12361@kernel.org>
References: <20261116110913.3555209-1-ckeepax@opensource.cirrus.com>
 <179681331709.38825.4630480210738410206.b4-ty@b4>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179681331709.38825.4630480210738410206.b4-ty@b4>

On Wed, 09 Dec 2026, Lee Jones wrote:

> On Mon, 16 Nov 2026 11:09:11 +0000, Charles Keepax wrote:
> > Currently, if a SoundWire driver takes an action that causes the
> > device to detach from the bus it needs to be careful. There will be
> > a period of time until the detach is recognised by the core, if the
> > driver immediately calls sdw_slave_wait_for_init() it is possible for
> > that to complete before the detach has been recognised. Leaving the
> > driver with a device that is potentially not ready for what follows.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/2] soundwire: Add a helper function to indicate a device will detach
>       commit: 6a79a1aee7d2291804692b1b0164a416aba6fac7
> [2/2] mfd: cs42l43: Move to core detach helper
>       commit: 57b9d3127d8d636e63b8a4785c2c6040f69c4baf

Sent for build testing.  Will send out the PR once complete.

Note to self: ib-mfd-soundwire-7.5

-- 
Lee Jones
