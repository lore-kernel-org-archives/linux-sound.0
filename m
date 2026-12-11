Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008344;
	b=JmusAmacw7UaXJn6/JXqmcF5VtRQaJgbVuozdVYsalOyFfiWiyNXADQ1bnuoBUiMHCAT
	 YsaGz62ZvVGlcxJZgnSmPefhJKa+1jjR6NbdBRRAl0de7yCc7RisGaelEU8NICbPawSAj
	 9IV+i1LLQ2BV3uHCiU0BN9r82G4VsnS84D7Pzp3CvbpVtveXfzadOuYnxtR1s2PldpEuS
	 SvVBh7VwF2JCgIZ2kDmxT8NW2wNV3i9mmnDv6cEGbfc8e1S9iVl2yYOOP+Eyt8C3W8t11
	 qLNQqfwlyE0smsxGpi8TKKuLW+9Bb4TcdcJyDuIlAshii03K0uKUhFyXRIRhlsuT3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008344;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=PAQlORGWnQLo2Tn4xWabP+bZRJ3Aeq2b1FfGODlZ5iY=;
	b=cyPKxNHjzcTZP0tJSpDoy0FC6CWBjfrHqMX1TIisyJ978tKvLu+YITZnT7QJHkc/nq3g
	 UDZfL29uli3OBpt/tQKJ1fOhl8TaEVJGTf1BFpmZe9mmMGBtsfAxzRkaHITmuaZ0DBrgk
	 uCxqf6aYNBymMNTOaoHLwQaQ2WAxJOGLDeZMgrZ6tbyOJdeG7ifv0sfOzgd0i83vchodt
	 ehKvmVTivAXejei0Ykb47xZOufSe5PUA+3EABRbNza86nWsrgv4EJSCKbhza/0gQDA+2P
	 FXAesCsh8y0ner1Ds+qQ69GsljcnWkE295kJr/7HrUcOfNJoGK/7bpGYbLmrmqa8TtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzS8SSEo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95119606A31A;
	Fri, 11 Dec 2026 16:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzS8SSEo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681961F01564;
	Fri, 11 Dec 2026 16:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008344;
	bh=PAQlORGWnQLo2Tn4xWabP+bZRJ3Aeq2b1FfGODlZ5iY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fzS8SSEovAloU+uNJRGjI8xs2bx0XKZl5cCsGy/mGf/zpEyabaPH2yONuIEzqbmsS
	 FlIrqwiuXb8YIxJPwacWFIVaAjJCpVQyOexIVyU2D6l9yXU1J3dyHIGzXs29uKcs5z
	 o50aQUtDLdvs2hiyxfc7nIIrjlm7Rb3IFf1mlO7l2Q79xyJiGiXaM7k0dZZ12yTQDY
	 vpqA7wWiOOA9f0hGiWcXyjspeYpj347bhM4YYbcR3LRh7ekSJSkhbGJYIjFQVg3sUk
	 au28Fey/quOhwmotv8SLfSzjMJG3S15zI/xGCee0LcsGQD9wRAobuILokbLY+FUx97
	 HITIyE36HTv4g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B6F391B056;
	Fri, 11 Dec 2026 16:59:04 +0000 (UTC)
Subject: Re: [GIT PULL] sound fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <87jylg6tah.wl-tiwai@suse.de>
References: <87jylg6tah.wl-tiwai@suse.de>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <87jylg6tah.wl-tiwai@suse.de>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.4-rc7
X-PR-Tracked-Commit-Id: 44a441dbb431a9a15f5ed4e6ed6f6269d66b59b4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b577f9e6ca038a4785eefa85cb485ef3316c85e6
Message-Id: <179700834280.812748.14701860495482354812.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 16:59:02 +0000
To: Takashi Iwai <tiwai@suse.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Linux Sound Mailing List <linux-sound@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 10:49:42 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b577f9e6ca038a4785eefa85cb485ef3316c85e6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
