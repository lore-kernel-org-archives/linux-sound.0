Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234137;
	b=FZLeeN7Dd53/Rd88CmmN9hKGn17RqaWCKUwoXA5G+AixyLilrdquuWqA+K5yDt2681gK
	 B2hj6+zgBgRMHTt5NYY1MnxTjRxrIm4O+swJvWJzm3TJkRSyY9s4xIyy5HiqcFsaxVps9
	 f+6AH9rDPZqaSqagg+pr9S+rkdnmVrqXkQpTHuGJZzOVIgh3j5QmMF9/Xjd1xBYvUCel7
	 ac71k0UWi+ry3A44xm6tY1DuNSC4Abzj6MGIm6iJJFnGdFyhhD8WnvyZaZ/TPnG4S28dR
	 yc5z+0lRyuYsNjKXl0BGJu2EOfENNfJxs71g/uIvV84W5/UPqM8YfZAhw/KZgj6uu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234137;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=V/77LH7uf6jLMvplv5+zqkjcoeT4Dq0PUEgo3/pdjwk=;
	b=C344XgIBnN/ZjZxELorc8SxeYDUDLILOBEZ66Pd3XcPd+O2aiZuCubKRAsKE6iS8Tim9
	 wiC7jEkhynbcRXrjv4Co94bSD7ycgCjafcgM9FWap7MyPnLi6Hm1fkIHnJZKNccZ2PNAy
	 lAPW7Oii0iH9CpRdJKugNQL1/GsYQD8SQKWwjjArs++f+4/j+DNkVNKVU0bGdIxyActxJ
	 EP1u1++ogn+aJfxUwctCdkubCU2JW9mJGTa+Tk2Sg00814x/02/JR4q1A2xDObpMcfetk
	 Majujic89SoLtOOgFnXLKJUTJRIWQJD8vxgZMTE3ylBXvrB+Q5g7Cqs5ns951jHmD1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkV9DTCu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1644B606A32C
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 17:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkV9DTCu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510661F000C1;
	Wed,  2 Dec 2026 17:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234136;
	bh=V/77LH7uf6jLMvplv5+zqkjcoeT4Dq0PUEgo3/pdjwk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PkV9DTCu24MrSZL8wKBqhk1oCwQ4CIg8XOxQNrxpcSLskTlLUR0PWjbA9so02pTI9
	 dqsRGi4OodnxKd7cfk1ygfnpPfwcn4VFgicU8Nh1Q/QfB4hXeU0FYu9Y6kqb5x89xz
	 wEiDHBXak0aLz1VR7Ht6Z0FqlRT3KgwLmDmVzdM2v7FZ2KtWbCBCR+ZXJ4OuwIBgZ3
	 QOMBXVxgLyVVm4HQ7kxHOEM5DlS60s0XcRV/L6ufkX/cKepAgqBu6zikbsgweQlRKv
	 pdY2Lhf+x2y5yk79fNxLlpiLA78vIDVCiGpu6CFJEMZK9Tl3WMQyrk64wXJHrCeWkn
	 hkiTMy/DxO/hA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id D7240355FAE9;
	Wed, 02 Dec 2026 17:55:32 +0000 (GMT)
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
Subject: Re: [PATCH] ASoC: soc-acpi: Don't include
 <linux/mod_devicetable.h>
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261201220953.2134843-2-u.kleine-koenig@baylibre.com>
References: <20261201220953.2134843-2-u.kleine-koenig@baylibre.com>
Date: Wed, 02 Dec 2026 17:55:31 +0000
Message-Id: <179623413180.888730.18012518393743651530.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=444; i=broonie@kernel.org;
 h=from:subject:message-id; bh=0W1OYE39O+PMBvGldx4/rLrcMBTqNcZHiIu+SqV6eBA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFoqf8b/pc2L3tw81dWw/rvz+tJdTHEpGSFRXcyRbeG
 qmgkDG7o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABMRnMnIsHJ2zyxb7qonHO8P
 bulLF5IPLc45s/Wv3UaNn0eb/SbYFzL8rxXaeeG9mfZMJ9f6wBW9i7Y6p+3k23RWYeUUvcWlU1j
 8uQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The consumers of <sound/soc-acpi.h> get a definition of all *_device_id
> structures via <linux/mod_devicetable.h> despite only needing a handful
> of them:

>  #include <linux/stddef.h>
>  #include <linux/acpi.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/cpu_feature.h>

This is added in -next so it'd break the ASoC build in isolation; please
resubmit after -rc1.

-- 
Mark Brown <broonie@kernel.org>
