Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648022;
	b=FLpHR+iEhl7WBT1FZ4NbTZJi0MyJFJTqFqlFcGWs0jJ9I2Dw7ToeDBfx6eTnEIDtBwlR
	 xCEzAAMp/LqzQ6NvcvOrkl+MZ5Lznf7twD7uhojFKn4RECiZPY1ZhiNmckX9X+XkpoqI5
	 fSD/65OZei4etILsZQKLtkY9O73jIy25MCBMMme/PudRIasU4UN3Ey8nVNyxhAlVk4rOz
	 M1oohdzNy0EiknMBJ6u2YrBOTEVGqPQt2q9d43yQ+yYI8e8lzw541/OdCaCh/va6BmJ8c
	 uV5jAh0/4vIGp33HhojxUfN/hL8uQ7PM9OEp268miKLC1AfE41hZlCgebQHpWnvnsGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648022;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tgrbX3R6B05+h/SDKSRl1kjmEtQG4/zTYJnhRwkXXSc=;
	b=nfE/UMTQ6BIfTCfecf+BsYyxC2T2U+L0IqRMWg3Wd26T46BEoRgdibHxnZaIjx7ZbAeV
	 VeRCTislEA73m5j9u0nFKyCw4aEvriZo/mTFdB6UQbx5wA9HeYu3so1RhI3sBgeSwmlsK
	 6Sp1+Qh02MD68hE4mE5L1+leUxbUWbVOiaEymZe62lJwsBIKqKnyv6NfuLiQ1chI7jGD3
	 lSGokf1E5x29MK4xaeDD2FzV8aY4xWHOZ8uLqyE0g8+KkcB3hmb4vzd2pQf5zBvjxWIeH
	 gTy0VX0jQaFhHe3RCr6T50tCH6kTBBCE3QEiAlvLfe7IufJAxqtwf0FEnl3V3V3x6nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHOwfKaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E6F606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHOwfKaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940E91F0093B;
	Mon,  7 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648022;
	bh=tgrbX3R6B05+h/SDKSRl1kjmEtQG4/zTYJnhRwkXXSc=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=VHOwfKaT5nc4svFGVzS07uPXxJctNzKS6I85GCZ4TW6RtYmTQqtD1wOSENcKE+Nor
	 Qji8usTLdvB3UW/vgHHu1o8lvmEJrJ14nQj7WH766vFrqH0VRC6e8z8I9AB+KhweyT
	 cNyqih+wfRfmjhuQQYxtXchFUqFGMH4cpWPZma+Ovbi3w1wbZQKpU3Q79MdLmQCuyv
	 XND8IL6rcodcI90eimIS7AkNKipjVPXZ6ouuxVBhvRzvSSZklyLOeTLewDpw6l42G7
	 9HKfyRBm9yu4Wkpfygu4/apQx0rPfeofiFnqnmjo7zHPXurQdNNEiYziJGFcY66+yM
	 X645JhHC4wIHQ==
From: Mark Brown <broonie@kernel.org>
To: lars@metafoo.de, nuno.sa@analog.com, lgirdwood@gmail.com, 
 perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 Li Jun <lijun01@kylinos.cn>
In-Reply-To: <20261202092812.2283516-1-lijun01@kylinos.cn>
References: <20261202092812.2283516-1-lijun01@kylinos.cn>
Subject: Re: [PATCH] ASoC: adau-utils: Fix divide-by-zero when freq_in is
 zero
Message-Id: <179640402784.164407.14002997756352374825.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:07:07 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1126; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jwHPyPfwL3exhuTbSLcRr9jnxIgxVo6wjSSE9gRh+ec=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1gS5enSdL/5k1DNhFYcB0+bOhaxfA1unOKf97N9jo
 759XjBDRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACby9Asjw//lyirsMg2l3Cfy
 KxvtdzBoesn+2yTIzdvrmqKQw9RewshweP6bfZHL3rQv6Zs2Py+pY01xXYUYV8q5z2yMmxs3znr
 IDwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 17:28:12 +0800, Li Jun wrote:
> ASoC: adau-utils: Fix divide-by-zero when freq_in is zero

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: adau-utils: Fix divide-by-zero when freq_in is zero
      https://git.kernel.org/broonie/sound/c/dfe62f3a0a44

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

