Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989698;
	b=S6kxubHkzmWGCHRjkRfuMhjGWgLT9673Grr85abCNFJW5SjWkvCIPN78fbN6LPc6rSUz
	 sNnyjc6Elu0OkuVUfSkd2mNJLITTYDia14VGTMUILNB2XnW9ws1rJlxp6yR9ayANDjKIt
	 WMJRGqkQSSfY/Tqbsi6fV7FZVcmxEeREty+WS1RJBk+GJIiewjA0GL5CoKtoqK/lJiBOE
	 X02wy9wXOk+rMcr9Q7dSi+xPSuObf7jYsv2VffjtOYWCVE1j6qJ6jQUUKtsXVOr8VKhdN
	 Si3f0RhJyHkzc2L1EYdAadmAr6lqsxFrEV5M1CGHqAosfVak5tRFYipxXUYJwqZl4oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989698;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=T6Sc9S+9Li1cxnZRtzqLedIMUX1WIhaaWfCspBkdiws=;
	b=eJpwT7Omjmi1FRvHuKtuB3COONmwi7gQD3cYTNRrMInlwY65+Siq4CBFyqRadjTRDUO4
	 gUVVFCqgXMydUTPFPidm1VgFpiGTSEu0DP6xwn7iCr21fzL98LrZC0WZW5ZxZryvSN2/3
	 AtgIFMpB8bV3IQr7I74btMAqK0eFbq7fB9Ofp1TdaFug5X9Pa3h8Ju80LkcFaI46EhLNN
	 21i1yGfXTktSH7pPIHzOmdjS52fkfEej7PC/GsuDKy4xtnsQOtWVzLLz0FuNdsuR9Ztf4
	 sNj5VDN/MwPEnDDJbGtfKlZaR+3YUNab7GM9md2ede+NysHt4dT9/hn73NpK/mdzLLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb2bmVyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A33606A31A;
	Wed, 23 Dec 2026 01:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb2bmVyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE281F000DA;
	Wed, 23 Dec 2026 01:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797989698;
	bh=T6Sc9S+9Li1cxnZRtzqLedIMUX1WIhaaWfCspBkdiws=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Qb2bmVywP8YQfWC2An6nuQFFydrGCq2bApM6QZmU1JF1lSa0kWX7jo/+ln89Ul1rD
	 b41+oNSGM28VeZ5OIbGtdqcaSCLLhX0WvxLGGQfGYNR4B2uYsXFG7BO4FDVURLt5At
	 G3W6L8oPe3uO7U+ECptNPO7qSyKWoX3sWHKXdU1h67tsZi9HP7aRJWD4Gt4o2T2IAO
	 t3oqX4GvAywW5M1q/1OD/Fi4x+2IwObMfYnXSGeOtn+lv6SiS1wV/0e0XChb/zECds
	 q/Z0sZSZVJzxV2CNN5SSPJk7MTYV77xdeIw+py5HFai1lYcDYra+18k4GpM8KkR607
	 Hj5c53o8DL5mQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 51EE83AE1751;
	Wed, 23 Dec 2026 01:34:56 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-kernel@vger.kernel.org, ckeepax@opensource.cirrus.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 cezary.rojewski@intel.com, peter.ujfalusi@linux.intel.com, 
 yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com, 
 pierre-louis.bossart@linux.dev, baojun.xu@ti.com, shenghao-ding@ti.com, 
 sandeepk@ti.com, v-hampiholi@ti.com
In-Reply-To: <20261218105833.11325-1-niranjan.hy@ti.com>
References: <20261218105833.11325-1-niranjan.hy@ti.com>
Subject: Re: [PATCH v1] ASoC: tac5xx2-sdw: fix vol down button detection
Message-Id: <179794978365.962067.9219932062404553164.b4-ty@b4>
Date: Tue, 22 Dec 2026 14:29:43 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jsgeOnyWYshOIEC0khRH4rey+qsNujlzlr2jEyW0Kzs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK1VR1aN6xm/91QzPnu2MG8gDP3xb88+Rgdnphl+1CST
 fXm/xOuHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIpTfDL6YPgYUH7bOKHsi/
 dz311eCr+LRtG4060w4qWjRcPL8t6ivDPwX1ipVJb+yW6jaLbzY0rbmuG/Brz+WrFbLHxCYtE1A
 XYAQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 18 Dec 2026 16:28:33 +0530, Niranjan H Y wrote:
> ASoC: tac5xx2-sdw: fix vol down button detection

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tac5xx2-sdw: fix vol down button detection
      https://git.kernel.org/broonie/sound/c/94986461ceca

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

