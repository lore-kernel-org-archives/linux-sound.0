Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499146;
	b=EkIIqtLMjHj+S6qhu8VKe0YJwWK0wr1iFSBZZ3tWnw2CSMtJNtpNUVvqo2uthtZNV6+8
	 ZYxsw3op+YOJHRHbK9h6zn9DKnX5Q5Bd8xmfc1bWXiIFbZqniGJeu2A+BaxkbGmTr+oVV
	 wmfxxUuqq7/3xdyAHkSDhoRfy+vIAEzSIxDmbjUyEb68na79TVDfZt4CLmtrMnys6laat
	 qRj2XdjEy7rY8+/ifmLMI6ApB+iWmAp/ptWKJotjIYs0m/MHnhyy0l4Scv0Bdid8I/lnz
	 4V5mmQOBBxTHkjO3Kv/F3G6eNmlBk41IffakmIJXSThnpKPFxv1CMlt4xZOeLvufTvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499146;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=RHtXMGmNsLacQWey72QZ1feRg9sWH9DMAnQkAOm95Z4=;
	b=wHsK7YJJbiNZRwQRCHGvukCkbO54O6pOdV0+uiavGOc/U7JfASvorP/iYqHAuxUfeihY
	 ZFTfJh1h/nR6EUB83FKHVTNSwNLSSDVqAqZ3sk04+Rse2l2n1B2vxKbIMJqkpLvBXgcyt
	 YnYCOo3zhGCyaICZDCABH3dgxTAkBEw6uoofZBrqBcJNMZqVTzOS3RnnDIz+rPIjR/i75
	 NRC0b9tOmoZdaTt/Z3yu0qWRXn9Td6dOPG/uqUtq1empJk6PAM+yEIAjZBkSIVgXhRkRA
	 9IgxxyVC1muk1CWyNpWNWQ340K3pow6Rez01DJoZdX54X3bKMrFr4XWyxCvYHp6gDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDx+b6jU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CD4606A686;
	Mon, 28 Dec 2026 23:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDx+b6jU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D1C1F000DB;
	Mon, 28 Dec 2026 23:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499146;
	bh=RHtXMGmNsLacQWey72QZ1feRg9sWH9DMAnQkAOm95Z4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dDx+b6jUwQ6pPt0HKEnRIbZvTEMZR/xV1QuQ/nxnGlpgo5gXsopW/bTmwVjnUVrfF
	 JEIwMuvvRerNl5ZloJ+SBQXEb5oVA++jajdK31dziI3omr7BQY0fwwWqRj5a3bEMkh
	 9WjK+/mBZTxUKBvLY6d8ay5rQlGYVYYfuirKtkBJ20p8D/In8VKa2XD6nURiqpQQgE
	 tD0IrFF3tr93fkt2deVaSFvH7XS5WdHmKTsjuK7BRNhCxzVDQZZZIXRMB0kN+yk6bZ
	 TNsPWipWIdh/zC61OL64WQgPmE3+rf4UeSPzygF8nJzoKu/eEOYD8WI+8gCl01d7A6
	 /8CbQ2b7zVBJg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 29F10436367F;
	Mon, 28 Dec 2026 23:05:44 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: krzk+dt@kernel.org, lgirdwood@gmail.com, conor+dt@kernel.org, 
 robh@kernel.org, Shenghao Ding <shenghao-ding@ti.com>
Cc: 13916275206@139.com, devicetree@vger.kernel.org, 
 linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
In-Reply-To: <20261218232048.1318-1-shenghao-ding@ti.com>
References: <20261218232048.1318-1-shenghao-ding@ti.com>
Subject: Re: [PATCH v1] ASoC: dt-bindings: ti,tas2781: TAS2573 product link
Message-Id: <179841293950.962067.10622624591370007966.b4-ty@b4>
Date: Sun, 27 Dec 2026 23:08:59 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121; i=broonie@kernel.org;
 h=from:subject:message-id; bh=INrfrepPz/p8IN2eb8Nk0lNzaxvfWmZ5GrfmN486JgY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXnusZN2UEpz8+hbH5pe+BqI7NV7yv/KS/jezq3fP3
 i2usbKtHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjI1rWMDOv89HjXFn8KjlXQ
 0Eh+J7Xx6uRFxyVumd24Vrt57RWh6W8YGV6aXJSOtugp/z/5q/f3zRvb7hgcful0xOkkU4HvCoV
 V5zkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 19 Dec 2026 07:20:48 +0800, Shenghao Ding wrote:
> ASoC: dt-bindings: ti,tas2781: TAS2573 product link

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: dt-bindings: ti,tas2781: TAS2573 product link
      https://git.kernel.org/broonie/sound/c/c2048fd43c3d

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

