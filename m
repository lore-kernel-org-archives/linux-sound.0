Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227908;
	b=KzSE48zQ7KPQjk9KkYxE9iXXT3NJkUSmYK3HH9wgaB4bU0yMdzW+LwsMfwx1MB2Ctngu
	 NS+MKG5T1W2TyBvSASJALDgUNmyB7Zw/d+HXTfvYCdEtsBHIL4YZJvqbuhJJihnuX/eaH
	 HZ0FxXchdcwsdoDNbV9qcu5q/yUAL8ZAn3lZI98HjKH8PQFGNqu1UjLwPbjn6ariqedJU
	 ExEHb+DPt6vOS4GzbR1LeFZjPixDg1wrz6NThdgB1t5M4wRN4PTuFMhzOq3K68n+1YvdP
	 hq7NR3Ral8mRnwyV013btLdPTf5wI1GX65w3yawGZbEdJCM/U+rMLClhe9twSR3dsDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227908;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zGSIiakQweVwIQK/6pi6znkYpR3Coco4d96ggvLby8c=;
	b=Xy9eWI2IzJuBO0neuCgtvPFPgt3cQqLsuJnLBaDlTTF0gKlL4uO9XFZ14n42FArblWDK
	 /1p23KkDu6ycveAsNnDJYnbc7RrvP/ig9m5PlbpiaGp6nCxAE3Oy50OCe4fdUs4PgL9up
	 5FQH/QxPtkaXOiYjjZ3gUwwPIVPC0XHZTUKjaIcl6MRUSCr5CGzh3DT2FXeVwF/hu4Lw1
	 Z7LcK74AEPH/Hmxr2oYlAFUzVkNBxDAlkNQ+xq5rJLwJktNFNBdO8QQhBAmvYcZxq2ql6
	 AT4FpqrbU+xj2LS6bYvSxCfx5Xrd9kOAIIwh8i4WpKF3kcC7slcKZy8dpS2Sd4eqgAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndt0coDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6E3606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 16:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndt0coDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57F91F000C1;
	Wed,  2 Dec 2026 16:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227908;
	bh=zGSIiakQweVwIQK/6pi6znkYpR3Coco4d96ggvLby8c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ndt0coDHRwNxnK/O16LQXDSnfZKs2Dfk3G9IAk3Y2XbYVvKeS1iUhuWvh1aMs1b0E
	 FJto58pe+VEfupEI0pfyYMMp/4IgGwpRbrzJxdflq9kYX6qbn1biqzp9CvnWR1ZWqO
	 F9OZOYLElYDbZ4HoYte84gftU/svIxeXW4miw8JlBYuu//gnyxDP04QiQYNqusBxwU
	 a9e5hJ6P8PrbMDWGGGrJqjswLwN//bJ4FXVrZhG11V7hBMa4MwWOCoAmtzB31D3g+o
	 tpBC8+hnxBVPGycGEQ/aNvAnbpXPvgBdGFmzxwqRkXkMcl/ZOy4Ij9PxWbUSk+AEvp
	 TrYqqZLmVLX/Q==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Mark Brown <broonie@opensource.wolfsonmicro.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org
In-Reply-To: <20261201-s2p-d101-v1-1-84a6b2587e74@mbzuai.ac.ae>
References: <20261201-s2p-d101-v1-1-84a6b2587e74@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: wm8993: Fix unbalanced regulator disables on
 remove
Message-Id: <179621892543.5852.2133759485628113709.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:42:05 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7ozqNAGIyj7CN+JMZTtqYXReWU8/KPbdnwLXTU4TRYo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFnB1+5YXO1NJoYbh1/msxzxreR8wZES4RUz1+bb+f/
 nfRA2axjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzEv5HhD/+VqzFv7OLmLTB8
 /YDdtbf8uaTW91Oh5uIb8qzv+b8Q6Gb4H1JxlpvRkMEuh9kgZYvvlhfyH16tqdso/F2+6l6fjKg
 vMwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 02:57:10 +0400, Arina Kharlamova wrote:
> ASoC: wm8993: Fix unbalanced regulator disables on remove

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: wm8993: Fix unbalanced regulator disables on remove
      https://git.kernel.org/broonie/sound/c/003beae76817

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

