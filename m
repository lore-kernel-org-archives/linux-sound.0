Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905221;
	b=xj7ufRUyPhX3JOCi6lQ48sDzMGVijSYa1bGFrdEvqRLdx8bSOgGN2le/fUPvSI90Brob
	 VQQK/miENHVK0WzMKBFJ/ohJ01zgMcI9qF/BkFbfY2T80djWyETj3cH8SpKRAB3vTegTT
	 glA7SlR/xMR/kHSTSmzD3+QzEcktU5zaXcczA9m6FdB3nN58oz5bgwzEOToAIAEOtKflA
	 V2ce9ukkpudldRELS1pG2aQ1MjQgu81zltds+nT8qYyQD8x+41YMYlVobG4sf2JXjjEcb
	 unTK0UJUg4pZiE+w2hU+1uH7GXctFRPUMDNcdKuT+tqZYj0AyhxJ68/fQDjWAJnDtHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905221;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=kw0kdm9UZNnkF8bJliVdNeDUCZHwcjdHdMgp75Tp0kw=;
	b=28KXgZScHQW1+oN3YhGgMTDFh4sTgVDIuE7M6f3hW+/PyK+KbO8sQBo0GqadHrdE4nNS
	 6DNhoSCBUuwkaLFEMZ3YYKr1D43BUDXwYZBbgwd+ueZN9M6EgQZeH3IelEMAYO/W70m7p
	 A3ab4Lemctmh6PV3Om9EH5JdjODw8l2zETHxbo+5SuPHS9VIyH8qFv94A/xEReZ8FP06n
	 J74kBzHW9M8BhlNdbGyXCmkomHdVXsdmcC4Pr5QuExYQlIr6+Bei/yWTF3HxnvceVh4HT
	 7bE90+IxaThL/r+cd8rYPCgqMJN4h7N6aLHXqmsTxB1v8uqjcKT8EB+YPU81S4+9ptA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdGPvV1U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2AE606A330;
	Thu, 10 Dec 2026 12:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdGPvV1U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796905221;
	b=fY/RQMaP66sDCnkE3cFjTiSy7iyaUN7Tk2moaE0PniSU2VAWtQT3ppO+th+b/hac2N9F
	 7/pDBBESR5UYETZua02JMtFWUWM2EtN6IA9WP8DliiX2gwEgU5a4ZrJ2AIOoQK0UlYBDk
	 GpaVBk11BZvxGjTtBWhZ2cKFu78qZYUl6C5dR6onNiHHkOgbxEU1pINroLhR4qwZhdZ/j
	 lIfB3gQgYXioiveP4s5N7L0GBgUcsETrcYuUfrdFnveOVolqNLGfZgmfJNYG8CUIagn9i
	 yWQbAA0LATIo15gsZRIcOWVPpVqdF0hJcSo0T9FisYqMPYsp8hTjjsJJoCtMxt+2xpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796905221;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=kw0kdm9UZNnkF8bJliVdNeDUCZHwcjdHdMgp75Tp0kw=;
	b=T1oLU/JUBe85XNfNgq1vrg1CTDULWThPQecbJkdwaic9Tj7Y0bJT9JIID/NsmCyI9XxB
	 O165cICnxXE/ZTJppZu392ZHMmC+Y563DHHtoMZ4C78mKAqC+kKw3qNrmbZFeo6B+8XUx
	 Ir+CAUqQQ0xmUxnMEH2I4CQ3mPk6wCAG3jkUsMb8bCjrzPmwQBp6dMOEIvnV1Cp4KlHvG
	 MyW2B4zMnMGdnewRCJys9aajXZlmJ9i6ZtuikZd2Nl2uUQvtregIqnrXAAXZXufpc2LQx
	 7CeKIVg71o+ZuXxdJFeDkfXZK0MIrqRwFsfGPYCXmNSulh12+HSTDPhymfiWYXDQdyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2FAC1F00A10;
	Thu, 10 Dec 2026 12:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905221;
	bh=kw0kdm9UZNnkF8bJliVdNeDUCZHwcjdHdMgp75Tp0kw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MdGPvV1UqgoG7aX8/8CIFtiAoGE5FUL3YCsQXbDBnkODZ4EuIdKTDbaRmfqDW9ySI
	 wGcrTyb2W8nrNzfRAA+EA/AgRQGQaMV782mDkZLTv1WLhpAQtCnFRFykSoLpVtAyeI
	 CqZ2JI+ASmehD6yTSzcvjHSxZbYt1Gr9UOuYNmFTX0lY2wUUmjV7QlIBA3KhOUbUsg
	 QqUqgcMVehMwneQBZRspbJZ9HcpmdKLU8m0CvVMV5NZBDdKWiDCeX9ySX4m9ojAyZY
	 jL03hoPTJ+6yYgJR7R5OA7DeqWsV/35q4Tnb3X9CX1ijMNCxRtxHSuHikx4hgxtjLe
	 k0M6CQQX+KSOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F348E52010;
	Thu, 10 Dec 2026 12:20:19 +0000 (UTC)
From: "Alex A. Mihaylov via B4 Relay" <devnull+minimumlaw.rambler.ru@kernel.org>
Subject: [PATCH 0/3] ASoC: tlv320aic32x4: Fix HP gain limit, PLL P
 selection, and add MAL/MAR bypass
Date: Thu, 10 Dec 2026 15:19:59 +0300
Message-Id: <20261210-tlv320aic32x4-fixes-v1-0-da719255f913@rambler.ru>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3L0QpAMBSH8VfRubbaziTzKnIx/HFKaJPU8u6Wy
 19fX6KIIIjUFokCboly7BmmLGhc/b5AyZRNrLk2bLS6ttuy9jJafio1y4OoHJxHg1ljsJTPM+A
 Peez69/0A6aeRx2UAAAA=
X-Change-ID: 20261210-tlv320aic32x4-fixes-9e9ae8ef0eb3
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905217; l=742;
 i=minimumlaw@rambler.ru; s=20261210; h=from:subject:message-id;
 bh=OwKea7Vwk9+K3SAtxp2z2/2JpELMGy2PCr8jPA0fkoo=;
 b=dN0lo/68caMSOsIQvKE7rWbk4A/4m9BM19l+VaYv05n1aTftp6thnZXq4Rn9WhWlUj/Iq05+E
 k6mS9ChKjUlDXx0Fmfk+4MP5m2TQ2ZzVfKDOTzwXuoqWhz+GSXuo4ke
X-Developer-Key: i=minimumlaw@rambler.ru; a=ed25519;
 pk=i0ApWt9Y9H+PQlEAgMFGcUuO62sOAccYMwNok0JTlhg=
X-Endpoint-Received: by B4 Relay for minimumlaw@rambler.ru/20261210 with
 auth_id=1824
X-Original-From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Reply-To: minimumlaw@rambler.ru

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
Alex A. Mihaylov (3):
      ASoC: tlv320aic32x4: Fix maximum HP driver gain limit to +14dB
      ASoC: tlv320aic32x4: Fix PLL P=8 readout and optimize P divider selection
      ASoC: tlv320aic32x4: Add MAL/MAR analog bypass mixer controls and DAPM routes

 sound/soc/codecs/tlv320aic32x4-clk.c | 83 ++++++++++++++++++++++++------------
 sound/soc/codecs/tlv320aic32x4.c     | 35 ++++++++++++---
 sound/soc/codecs/tlv320aic32x4.h     |  4 ++
 3 files changed, 90 insertions(+), 32 deletions(-)
---
base-commit: fefeac395b70f9c44f5cc60a85378825d43d9287
change-id: 20261210-tlv320aic32x4-fixes-9e9ae8ef0eb3

Best regards,
-- 
Alex A. Mihaylov <minimumlaw@rambler.ru>


