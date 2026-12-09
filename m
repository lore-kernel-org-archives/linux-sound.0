Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813321;
	b=ec81RbjfpdUVF8rNofk7oH6LU0ti2JcDIt2o6lbRWxX1Tjyg3NW+ewFvjM9phjzhT0gT
	 FSrTAMx3v1Sx1HxUMIQkEWqYN+a8qoorhoGGbmewj4nRtYSOAU6agYuaCwQDSrj2rrSLz
	 n0bb+BeQvGH5BZF2/wA1M1NxbTPukTcPAJVemRnt3FbGqm1pBYzhHUhRF4bED4AFyKbHe
	 Oj0Qle2vXdEFHQzpiaXIljRW8N9jUMI+lwYWMyaOa3Uh16nwMSv9n/YniYpmvujs89Q9H
	 9gZq4sc7pV2ceyWMJ4KQDWg9C5vZRykn2T0oulm5/58V2qbDpWrYEbH9u/0GaQAL32g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813321;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Foi4eZ0iPwQ46Nd4QWJ5yVKTE86Kj9t97uyjoA10QMo=;
	b=EQAEKBpa+cLkaq02XQFXm62DDkjGgJE2yU4RV/udmh5fcC5PhZBLOFTz6P/6/s3LwmXJ
	 DqzNsB5T/eQjQUjrJLUwDo59OrcjTkxos48L/m9n2sZ/vvfwK1TKNTEONFyWzTjanjQ1R
	 Uewy13lkmuMFQKiRNVwuA8+nbLDjIkxunnhCKQcABy/6M+QZIpiN/JKR2cnABNCJFSpWV
	 tfW+T1hNHG1dmVRjUpGtaXlusVKTC/xiElPKzz3mCYFie+/C2sgKA5pPhjZkHjsIUhoOW
	 R0yHq5w7bIHtwrVLBrlk2q9n5ERv1o4Ue+cvdiS1To3BHJTZbNZEuGu1q144MekmV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmyCR6hz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D864606A33E;
	Wed,  9 Dec 2026 10:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmyCR6hz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0081F0092B;
	Wed,  9 Dec 2026 10:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813320;
	bh=Foi4eZ0iPwQ46Nd4QWJ5yVKTE86Kj9t97uyjoA10QMo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KmyCR6hz84JSLC/XVSyLJWMDgsPV39vaFsDrIhBfTlpFgnsu83d1lDFixn2gdYUOI
	 n0QdXxbnguiIe1Qnm1gPWsLDwEqypdHpfg5pQjNM7H8mEJTqCe03zfWkl6LXBGKFqo
	 qRRExpYaSee6FWj4wl3k/auFyBmiDykfoB9fyoAwUhQCWv4TrA+ALZjX7LypV0ljU6
	 bg10R1+pDiSJyRjAha/xOZAseOFsvAHZMtstBfjPV717fE/EnGv0UMX1ob7pfTpics
	 r/7NpS1KdO0UiT5JhsRI8WDoBULtsXajqeqKiZ3o6oYqEFlo45V44XNpyUBwLfHl/0
	 MIig6SDX6nUJg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, vkoul@kernel.org, 
 Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev, 
 linux-sound@vger.kernel.org, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
In-Reply-To: <20261116110913.3555209-1-ckeepax@opensource.cirrus.com>
References: <20261116110913.3555209-1-ckeepax@opensource.cirrus.com>
Subject: Re: [PATCH v3 0/2] Add SoundWire detach helper
Message-Id: <179681331709.38825.4630480210738410206.b4-ty@b4>
Date: Wed, 09 Dec 2026 10:48:37 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Mon, 16 Nov 2026 11:09:11 +0000, Charles Keepax wrote:
> Currently, if a SoundWire driver takes an action that causes the
> device to detach from the bus it needs to be careful. There will be
> a period of time until the detach is recognised by the core, if the
> driver immediately calls sdw_slave_wait_for_init() it is possible for
> that to complete before the detach has been recognised. Leaving the
> driver with a device that is potentially not ready for what follows.
> 
> [...]

Applied, thanks!

[1/2] soundwire: Add a helper function to indicate a device will detach
      commit: 6a79a1aee7d2291804692b1b0164a416aba6fac7
[2/2] mfd: cs42l43: Move to core detach helper
      commit: 57b9d3127d8d636e63b8a4785c2c6040f69c4baf

--
Lee Jones [李琼斯]

