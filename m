Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332482;
	b=1bpszlHOIxz0xMSO2CNytNL4aBiQQlZUHFVLgxRXMgMKsryUJ2Oo1MS8XwvsGc9iypCK
	 t1e95sELTIRQsBZngIUsD4l2zvsFQ4B+46fcQYjf6d6iEQ4lrgWJVIi/Ouko5z5gk0dSl
	 jPQNYDmgyrKCTOYe58/OxYYpty6TSAqqpQVbXfBIGuhpQKABNeQwD9FjIKMFugUeGYX+V
	 TENIY+26G75LndoqcBJBhDRZ1vrF85qWFr+u7YZtK3nKzzcOKAfTSNlqvVEY5B6pj8hbA
	 /JM8YF/Ep8ptL/g92n7IJ/g91HKHzbfoWlucVi36Xn77ixYI44d2J2HvvKE8HvgYwfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332482;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LRQIY0bUhV0FbklcheVJFW4NptvVcGsfyCc7bkMS1As=;
	b=5Thd+gomWQbTOEFt9NYv6SFGAG/MT6QweOPXJ/3gU6WgeAjkY6XWb30SK1uBqxAoIL2V
	 40rqEddl2ocBSQdaIrr5B2Vx0JdsRiJEDOocCpl9kWDLljv58gF+RTMcG5cb/ZeK8TAN7
	 lK0Ip3XHUUndkFV3/6be6SHFRiwXB+MRLhtN8xZpYPF+iWxNkt1zRV8xx9s3iPGcre3in
	 BhOwLsepUT2tD4nlqDr3PXcW8faLDuZN0rDU2NIYeanbLRuh9ry5uaixJkNhSGo6BRdzk
	 q07uHHDLV9890oJe6WVE1I8Vz27eC4QBqcgT6nRabfNbp1NqSd4kYbamdo9vF+2WzKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YaPAM/aQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D76606A321;
	Tue, 15 Dec 2026 11:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaPAM/aQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35B1A1F00936;
	Tue, 15 Dec 2026 11:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332482;
	bh=LRQIY0bUhV0FbklcheVJFW4NptvVcGsfyCc7bkMS1As=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YaPAM/aQxlOKPOvoaq+IO2hZvwIy9YQfkZc184Jqrny1l2nJnyms7cTh9bybTjPJp
	 Vp8YzYuYZGSV9H9QSp+8n3v/kAudopXAwIvtpJbx/8iaqLn6P56UCUb0uI6T1dfvgE
	 MzqtTBnoM3fqWPjhcFgBWTfaVl02+rAtZcS93FXtMqXNFupUU/rZ2YbXyopjuWByyK
	 Q3SzMMNiKbHmpqm4oYEwWmY4BJELnKqZlbXX7l6PhWYKFYrV1lFxftryrLEL06qfBg
	 K5FUfz34OoO0H5BwkwVRbr2XvXEmDz5OM+VEfu31eTNj5FSVLXZA2R3wTs11KDftm3
	 kOuMVfZHmh2xw==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, Lorena Tanase <tanaselorena3@gmail.com>
Cc: patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 daniel.baluta@nxp.com
In-Reply-To: <20261210152620.11885-1-tanaselorena3@gmail.com>
References: <20261210152620.11885-1-tanaselorena3@gmail.com>
Subject: Re: [PATCH v3] ASoC: dt-bindings: wm8741: Convert to DT schema
Message-Id: <179727038851.34690.2256502699459278049.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:46:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1113; i=broonie@kernel.org;
 h=from:subject:message-id; bh=znuvpyAk0OwQW/6WbTCPML6Ghkts4v26c99yNhYiPIA=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGshHf6i+gXjeQ1mmS/C9JufTwjak7HN4Yy+a2HcC6rklHiOn
 4h1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmshHf4ACgkQL+9zsLPQOIlfggEA9OMB
 JsVZ4V4oehG7ypRCGm8ZazrwFPf4vKmFojk7iqoA/Anq4G9hE1/X1Jt/A6FQzJpX/WDBmA7xOvl
 ageW5VYUO
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 17:26:20 +0200, Lorena Tanase wrote:
> ASoC: dt-bindings: wm8741: Convert to DT schema

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: dt-bindings: wm8741: Convert to DT schema
      https://git.kernel.org/broonie/sound/c/fe527c9093fe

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

