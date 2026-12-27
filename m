Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499150;
	b=LOMy9JUW7SfAtP4PGhuyCLei8u0Tkh/UiyO5m1iiY8dVRUhnmdjmAyivECZsOtHBrymz
	 qU544Gedder2Q3obZ18+0pdfYoVRlrWFmHv5wHIcs3Vty8vbxuydjzNhsiK1R1U3lo6Qx
	 7fCiy7OR5bw0Y9KumsvqqEJsBLJWBfXLuDbI9AfL4l0hM402dMKvGp98KhyZyEVH3lhmT
	 T1qcbnWZEy+ZLKr/5DrXDQQtE/FN6MMw3eB1PpWEKjulSSgDcsJCOU9R1GoCeDGPM1x/m
	 qioq+9sL/SOVVOp62JRVeuDJwlxz4lwsWg3IfiUWQ2VxiTalhMdOu5B59S4wQj0qhjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499150;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VwW4tdZA988Rb4NunqshWEG8kCc9TQux/w08cIKLMYo=;
	b=c03AplX8kVcYF0aut/DW4cw6GaXVt0OeH7PDzNRRma1AKzww1r6QD/nVD9aIZg5SqCH6
	 kCJ/DmIE7SZFKfwkkSWBI00rQtZ1EY3rcxZm1wwSPkLCQQX2sVNYDBjN1EQfKEF71g4sH
	 I+hYES2DX4HwMLdLVy2rfaFsyOsl0diqVpskkvTne+pHCp3rpCJnA42CtNfr+zQP25jUZ
	 5JljuaQPaqiwZDF4LvMqIoFGtmdoccKxIePMcbiCI/SQqyLrNxgJM6JWNxhGgKstysUbB
	 brlVcO+n+qxQ/u3s5VdV3zbMHV8fL1aJDpmeH2LkUbl+OGRy07p9tZnmtH7tG1f57XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bahbrj4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F72606A68F;
	Mon, 28 Dec 2026 23:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bahbrj4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3531F000D9;
	Mon, 28 Dec 2026 23:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499149;
	bh=VwW4tdZA988Rb4NunqshWEG8kCc9TQux/w08cIKLMYo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Bahbrj4LPjfcsLPZGrli+NopsS9CCh6XCJmy03tGYn/NuatllDOHwTaHjMBc0yNMY
	 ezLHwPcbCqZACR4bAgdfSOPJUXlx5G+4azODipwlrhm4EKR9Dg9KuCKTPl7onnvWI1
	 8yiFY0QnzZ4PgGZStqGO5+c9LcT2orfu/9z0fW79VeuzzxBhLM6ORLY6EcQq3ObkRp
	 ixl1ZzUmm/7vMScCNlUjk/PcoJux9t2SlyX6ConpSQ3KSxpmcwitEnczMw22rCjg1P
	 +JXNwrCyLO4wZVyMw1+j2mURaeW43QvDGjUctrHV8oCr7jCB1dt1vRLvPLq9g3WART
	 3MU3sEnjEkmnw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 01D6643636C7;
	Mon, 28 Dec 2026 23:05:48 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: oder_chiou@realtek.com, shumingf@realtek.com, jack.yu@realtek.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261225110226.862898-1-sammiee5311@gmail.com>
References: <20261225110226.862898-1-sammiee5311@gmail.com>
Subject: Re: [PATCH v2] ASoC: rt715-sdca: Fix event generation in gain and
 switch put
Message-Id: <179833114939.962067.15876077879675474907.b4-ty@b4>
Date: Sun, 27 Dec 2026 00:25:49 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140; i=broonie@kernel.org;
 h=from:subject:message-id; bh=MxDUSWRjg2DJvyI9WLbTlHJc38gpFnccyGwXDKo40J8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXnu3L9lx5Q1v+qcKW1kPhefKPCrBDbyGj1dejm0Ln
 WbyhKugo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABNxmMDwP1TBd1vI4gjpmTed
 Y25Py7yZ2G8nabSx0eScRkr1sRmnLRn+Csza9/mezKrwKg/TWinD08GXnv6aL37Od72p5uIer9t
 3WQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 25 Dec 2026 20:02:26 +0900, HyeongJun An wrote:
> ASoC: rt715-sdca: Fix event generation in gain and switch put

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rt715-sdca: Fix event generation in gain and switch put
      https://git.kernel.org/broonie/sound/c/a8ce1d5af6f4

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

