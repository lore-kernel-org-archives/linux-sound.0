Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055674;
	b=OBKY3jstpH0fAvlrjVGUiP8UbdWCZi7pmE389hPXRKAZmewwSJGm719aW6HfblikG9Ue
	 3z7MnHVrUl20SjdbtuWYQxJTQEX9IafqkDmihFK/gmxOf4H6UCfWzi+L5KCkccaKQpm/L
	 35MMdkEyDsEcq0dmVcLoqfLcf7b3WeCXQxHRxeiVg62/S2iN8ICg+rF1SLkJAC0ONsBnQ
	 5AmpjaQSsSXsmIHM7RGVyX0nFsUhj7dUvqW0QNHjwg1I5gS/S6vmvSvGyRLzdq0ZRrGsc
	 XJ7ImZa2vxO3MFFaSOh6LbQGaQXEesnVK87XewNKW00qkfb5KKV0qb62nhJ4soDiXGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055674;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4fisbcJ2kRnP/Yx2L/K/T3ClSQ7SUIzQOL9RH3kFK8k=;
	b=J1Xw379aYL9gvt+y/yhszINvMgsVTD7xXAQNASDeFLlo8ttKpWNAy7baX3vAmDP+n4bE
	 Gii+BjWagkqdvZgfaLkw9DTlhpf2pbZw/H3vu42g22XfpldUQtyKwknTCSy1MEc2LeJRb
	 AU82Q9prehUHHj2JB3XZz0CIzCa3d8Wt3spYm/B1As2JrCA5vrPJFsCL6yAx2368fGiG4
	 pFkAMWKQLv6lFnlrD2GcggVQt5A3E7IOqT20bUuTgVFNare207VimCcsR7XvDlFJXJJdb
	 EMpLozEPHbeXNCCur2Oh+zv3sEm55R32FeDQDFzoYTTuuMX8koMSZq8umghC/xZ9CpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaekOltM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B274606A320;
	Mon, 30 Nov 2026 16:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaekOltM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6EC1F000C1;
	Mon, 30 Nov 2026 16:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055673;
	bh=4fisbcJ2kRnP/Yx2L/K/T3ClSQ7SUIzQOL9RH3kFK8k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QaekOltMn7qbqaj1m1OacUpLw8HgxViueiwzYA+U20LNXJh8BE0IOdkqTefVwWG9M
	 Du/cklyRAwiHW9BFqCsR3Dp1ZUaQtC0XkAns0MR32MryvnqpAffrgq3cHoagJsygRr
	 6eSsAPUuhkCkMr5PDF3m8Lssr2N5QqeZs0c1YS+hjgKbGzcqEhgZUlHA911ESvin2Q
	 XJsxGnLrW++HfxWQsoROTdUFHuQ0DugXjIfDHBiUtuZyR4rMBf3xYb14IMc9MVadWv
	 0S4+8dByqJg8kgJX35V4F7Rw8L48grNjScfeCfyXe2q+LmEjJO+R5q5xLn4cDzc5qx
	 WrQQnNYHNk2bg==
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
Subject: Re: [PATCH v2 0/2] ASoC: SOF: amd: acp7x: fix S4 resume with ASP
 carveout firmware loading
From: Mark Brown <broonie@kernel.org>
To: sravisar@amd.com
Cc: broonie@kernel.org, alsa-devel@alsa-project.org, lgirdwood@gmail.com, 
 perex@perex.cz, tiwai@suse.com, yung-chuan.liao@linux.intel.com, 
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com, 
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com, 
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sound-open-firmware@alsa-project.org
In-Reply-To: <20261130090246.3653208-1-sravisar@amd.com>
References: <20261130090246.3653208-1-sravisar@amd.com>
Date: Mon, 30 Nov 2026 16:21:07 +0000
Message-Id: <179605566796.253439.12897690593012106755.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=849; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fqq6V3ERgJT+QsRuej4NaeLIMVLp+a5xoadoeFB8TII=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5F5WcaY52Mfqrm8hbzBbDeLXtoMmTsOI0d0/O9c/47
 j2eyZ/cUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIk0/Gf4K6XSO+eut/Cjvf/n
 LeZ5eb070vG6+Zbp3wsmct49/aVfZzMjw9N8zyUHN/m6a14Qm+esMnGWfOdK9+myghvMjjEvYnB
 y4wEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> On ACP7.B/7.F with signed firmware, the DSP firmware is loaded through
> the ASP carveout in DDR. The carveout loses its contents across S4
> (hibernate), but on resume the loader still SHA-DMAs the image from it,
> so the DSP fails to boot.
> 
> Patch 1 enables ACPI target power states for ACP7.B/7.F so the driver
> can tell S4 apart from S3. It does not change behaviour on its own.
> 
> Patch 2 clears the cached carveout firmware address on S4/S5 resume,
> forcing a full request_firmware() + VALIDATE_IMAGE reload. S0ix/s2idle
> resume keeps the fast path.

I'll apply this but I'm not convinced it does the right thing on
hibernate, we don't notice that the DSP was powered down since the
snapshot is taken before that.

-- 
Mark Brown <broonie@kernel.org>
