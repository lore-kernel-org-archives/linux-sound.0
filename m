Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759794;
	b=XozOWPCP4P6tVYgEe0SVSdctGoxWmxfVp53zC5RbXiFpaPVes2DMknzLlrWsP5In1GF4
	 H1mtqv5LAz5TzwL5Kv2bO+4mEuUXl9jYhh5SGkvDuyGS/ON5lykxy6GqA0fF/EbH7mGRS
	 yXSjHY9G9FXAMxN6U0UwRmX+3Tjevy/G7CBYW+AN4uwYiHj58nP1Kx3UMlE7Ab0Kr05J2
	 2GvlzDGu6nVB1/f6CQBvTm++zMAKAxuTRj0uKVN2Uhrj2sDikzC10EP8UZxBXSZvwSOFz
	 EIDug3skGNXFxisqT/ni53E62lpMQIFukQeoGb8rUhCUean0iHt/e9zlfKGIPCg1+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759794;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=h9tmiKk4Fd7yiBl+YI9USbAWGFA+eZp4rmMPXPElWAA=;
	b=cL6Ug2ALuq5wj1f8AsZCYAGDNAHFfNpO17w7np9k74DH5CZIAVKC/UmlVzIJYdgkNeGa
	 l1JTibI+INbZeDv+zUS/axzXqxJiVeUb/Yybj12g8Ap0Y61XOX5iG/qw35MygROpY/AYc
	 vtv+SGpWJo8r83xakboDKIEQpkbwnWiuoIAMg35svnBW2mB5qmxFwxav6NP/2aKy6xk0X
	 8sZ2vzvhSGAZK8ynUA1DiqQ4w2latL0axNd9bluenMgwuLBIZCsy1D1QrEDzTh7yIxj6c
	 gxKM1nZj+zl+D+fIKHYq2NLQ1oOpy0fkssxQBBrfB78e7D+dxLWBIqBhyZgeVwjN41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuzuIkHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC91606A31D;
	Tue,  8 Dec 2026 19:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuzuIkHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A321F0092B;
	Tue,  8 Dec 2026 19:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759794;
	bh=h9tmiKk4Fd7yiBl+YI9USbAWGFA+eZp4rmMPXPElWAA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YuzuIkHik8H5WDQPq6j/fwcdpOvU3HYTnCheiq35AOjlNMaz9wdN5oWo2ktcs3Ryx
	 2nqpRJXg7xnkoo+g4aWxg5bS0aJvKKssAZYbambaxoKKZeP/g1jSzkX66mA5IP++Ov
	 XRCk+rBXuCTSQkqUDTVakaSCyUzeh1e0/wdOmf8kRWKIKI8rYC7JoCSMc+v6Ivrsr6
	 kD0UITJKHS4gFZ1PvryuIJVQ8ZO1+IK27RNCzdVxsdQxMgBbOrRj3sfDbSC4aojVHh
	 kD9QoUw+r9ILLIdyH8/M7140Itd+r4W70VHmqGvJTS6mZHJhICUQxFSl10ohZaUOKC
	 Qac0BLiDD5Hxg==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, HyeongJun An <sammiee5311@gmail.com>
Cc: perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261208001011.1301320-1-sammiee5311@gmail.com>
References: <20261208001011.1301320-1-sammiee5311@gmail.com>
Subject: Re: [PATCH] ASoC: dapm: Don't shift by a NOPM widget's shift field
Message-Id: <179674795520.6344.18373056117754783475.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:39:15 +0000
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
 h=from:subject:message-id; bh=pqx4oMycEeFgzNMG5Q2w7UxtATe0IN1UoHncFt4ZlOs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlEt4rXX/CtWjryZvJl9n/LOmJtuOQZJxmuLp6VmJsx
 8csvcxvHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIfz2GvxJ/Mq5Uvmzq/Pia
 ISJ1d4b75GL5m0stvxTGOqky8tbbn2BkmHQrP5j99NnDS7peuv01OSMo8OLzrLzb+lX7tE9e/1N
 7hBkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 09:10:11 +0900, HyeongJun An wrote:
> ASoC: dapm: Don't shift by a NOPM widget's shift field

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: dapm: Don't shift by a NOPM widget's shift field
      https://git.kernel.org/broonie/sound/c/0ee2dbb5a9f9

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

