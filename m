Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322988;
	b=mJRt6g12iDOPig3VW5XTJ9eZhompLaMnfs3dKeuKc+ZC3LGr3l/JpIiRTbaQ2CjXl1ki
	 50ld8HUgEf8Kbq28lCpQlEbyQzCiKlKV28Q8ga4ufvMsyWlBE81jao0E44ibCl8tthKmy
	 36aXJmsHZfCUbH98bSAXWJ616G+BRhb93tGxs31aBIvqGatYaTnvFQprk44EUpPlnHWVf
	 hl5JaZJP+kxw0c4A66XvqdxYJCK/yX0ExTrQym/Ryt+zAI7kWSCNl4E2BQ8mgV3kJb30A
	 Ro1Rfg7crcJjI/YNYmwH0Ltv/EyleBH3oNmIBmJLK4LTSVFSQOjvAPUCby2eT71RqKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322988;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3O7fR68XV1DmgxDTVk4YzkNAS+rn9KIoXAg4eih6JD0=;
	b=Kf2Fl77K2RDWbChyETWg7Q+97SHABWe4kV8LwqeY/IxuGdhRs/77B5NAeppMpr5hBmKH
	 zlHlggnaVt3k9C3Jg4RKgkYXAWlcE/cDc3mcL3cTlpxJ8NxYTB1GqXKoWJ28f+1P33be6
	 gNe0N7Q0gkkkW2kuvscDkTT8A22TQ39uZkJ3gaTYpaCQWaKjwb8IQPDQao+29TsgUkQy2
	 VhsafqWWzErtTbkuCkTKHxka7TLVM9KZiUmNFv2vUJRSMHnicx0Sz5sCl0nsEzW4nOjQY
	 jazZsHnl+GpwXal5c2jQsxnSJsh+9zajqMLF/n50GvVmceteLvYsYCf2u5Muwpt7KsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmpJdwDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717D9606A331;
	Sat, 26 Dec 2026 22:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmpJdwDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C8D1F000D9;
	Sat, 26 Dec 2026 22:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322988;
	bh=3O7fR68XV1DmgxDTVk4YzkNAS+rn9KIoXAg4eih6JD0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JmpJdwDnHaFBnB2UqUoEH+L9Xjy3u1z6XrsprEzTANyDphnIl0f4C91/Ut7Yvk3NA
	 hVzOEkEoCvvvWcGjBQvDPz4j8EShHsvgsAs5MWxe5Q21J2xHa46WxKGd9Nbg1ZNXY8
	 c1EmLSCzwagHHytBUkUHN+N8Lv2pyND30vDUydQqk4D8KYQ2oReCUj40v3lONMymz2
	 o1AFWeJ5aZ4VpsvfF6/arcR7WoTDbMU5XFYuBsOY0xX61bjyXWHNbWTLDecL3F+R5b
	 DgjPFfmDHpdAprdrJsNSW+Sv0/7ZODfODNDSRR6+IE5oPxzajrUJdvgtDncJ91aY9c
	 g9rzg3t8XQzlw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 561833EE0853;
	Sat, 26 Dec 2026 22:09:46 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Antony Tirel <tirel.antony@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261225122410.376274-1-tirel.antony@gmail.com>
References: <20261225122410.376274-1-tirel.antony@gmail.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP OmniBook 3 (board
 8EE2)
Message-Id: <179831296317.962067.493414667647551553.b4-ty@b4>
Date: Sat, 26 Dec 2026 19:22:43 +0000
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
 h=from:subject:message-id; bh=jgUniM23wF2BFhDZwVGtHM3A1lbQGhJEDbBVIL1WZfI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINrLV+3JdbNu/DldrHJkcPd/J95FO8W5/gW7BY4Pisd
 R9kXjp4dZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiv+8y/LPYvDzPOjde6c3H
 YJ8dR3TEpnjnz/i9bv/1NXMsDJXsFf4wMkwV3jdZJ8bX1qPy/2Kn+dUmAp8T0g48q64rMA+/etq
 AnQ8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 25 Dec 2026 14:24:10 +0200, Antony Tirel wrote:
> ASoC: amd: yc: Add DMI quirk for HP OmniBook 3 (board 8EE2)

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: amd: yc: Add DMI quirk for HP OmniBook 3 (board 8EE2)
      https://git.kernel.org/broonie/sound/c/d7970f83a759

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

