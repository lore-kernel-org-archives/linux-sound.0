Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667288;
	b=1BAF5bfkZu1s9mrCFU7OFnGkWn87iZvTQQmrwKokDpZtvl/I6JQNcXy2McGGWUME6AoJ
	 KHLZwQcfjXJv1YLGrmItBmXK46MY9JwKNyx/GOFXzWCsH1N6XfWDfC5DMQg4SkLar4wPR
	 7ig6bqqI9hyMna5hH1/oqNEflHf/BUknV3FzKe3XEAaJtn4NqxqBxDj5aopUVwIUi7k7+
	 xGDU581Zfw397tTgiMSxBKagTKsJ4hX8hvafkN/u3U0PRyFKJa4rVUjzqACO8xFgjnNPy
	 WDp066WU6eWqaydNCyGwqhLs4nYqYPpM1mdUsn60zzmb0O5xESIdoQ6xaXzgi5DrN2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667288;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rwoj/dEyK0eIZE3Z2BJj7oohW5y7sy7Ou1+sO6VuN1A=;
	b=XXq5950KjFWd8OguDH+w3GGTBfY/aNs62da5du+eT+FEW+ljh7tyZLaG1anceNJR+X6e
	 vHYcJrcvqiOcMj40JnMP8pRAUWu6uCbDvT69+CGQwz7renlq0XbqfYofSAXrXpn7GpQQG
	 fG6+PmXsmoA0LhWK9Tyz9G3SJt7VxHax6Rv1o63l8imnzeS+E8er7A1elscWbiBFpX+6O
	 r3uMRf0NEqMkaPdxgtxagj/ZSsF3f3Mx/AmqxXdRMY7fC72Iau6ullZk/rUPMA3GtTkao
	 Hh5BwIygOmJfMXJDQf4xRzR6Wd/uO/0xrc95VxzTHI//ZSQunBxnxRJscWepQ9CLqiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm5xwOW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316B6606A31D;
	Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm5xwOW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C031F00936;
	Mon,  7 Dec 2026 18:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667287;
	bh=rwoj/dEyK0eIZE3Z2BJj7oohW5y7sy7Ou1+sO6VuN1A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Vm5xwOW6VjbnZXk6C5R8socSEtlVrsJXKm9+RLrWCxYBkYnY1nEmD/RxKMtHDdx/I
	 DpULlEe9uXKlgCvYYuVCxCRKq3jS09dGRTqxr8KteQrT+9cL/vUXtNg5qx3C3TAG2o
	 XWMZKEqWHNb57aDWgtBa82ziKjgGbTsoItUQ4ymSm0Zam4H73MxNhLU0GmLvUgFWXJ
	 7UK4+59KYuSC9kx4fNbLS+Secemw1hVPGrzSqliksBF1OPtq7Yoa55Q2Una/+ZWZVA
	 dkXqMPYI+E6QtsPu8kFuk1LRAQd6SiQemHg5FLMj2RA+DgjCY5ZO+P7MPICTw7UVuI
	 ICm2YS+rNWTTA==
From: Mark Brown <broonie@kernel.org>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Andrey Starostin <ndrstrstn@gmail.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207165042.19853-1-ndrstrstn@gmail.com>
References: <20261207165042.19853-1-ndrstrstn@gmail.com>
Subject: Re: [PATCH RESEND] ASoC: amd: yc: Add DMI entry for Acer Extensa
 215-23
Message-Id: <179666375321.222727.13155377254639432583.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:15:53 +0000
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
 h=from:subject:message-id; bh=bPhWjg1VhnUxn/Q6j58JbAt5w1dVJRsmib0thRKwmJs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFvk+pa5b1+S5za6l7Yt6pC887znAl3LXQ/yLSFhD+c
 XPK2u+LO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRpcsZGSYysu+vPNTJWrTj
 z49Kox6Xf+fMDx5ZuvGhTsLGiK71gf8Y/tmfcrEPCrw46/feyyf6pv/e8UT/fvFz0/Oq1x1iXBb
 7fuUEAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 19:50:42 +0300, Andrey Starostin wrote:
> ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23
      https://git.kernel.org/broonie/sound/c/846c8076334f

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

