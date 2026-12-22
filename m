Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969305;
	b=WsS1Nu85GWq/OlJYeKFL/6EadOmpx20RVztBggxblB0wkXr2gLdA9xt/AiBozJCIo3BU
	 ZV7P0FeCJwsoziTzovK24k8c1RfjgR7Hzm8l6RSsJzIbqotx8w0vM1/lF8FSiQTr1TOjR
	 2+IdaDZyC1n8NnHCK2GASfrlftUkMIjY1izWy/AMJcSwyLNnWFS/WsZYEJKKvUzpBQAeX
	 jsJaEgR2UXYSaHQMZ2WAcRnrYCZLHw1ZB5WqAwKF+ABfjH7YOZQ5AGuADpRg6VwZtgL3W
	 TC8+NfOfWd9dPg/ytRix8+ZwFS8YYpIxttnuJhfoV9ETdoZWzQ5lwfEA24WqS9Myrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969305;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ishcxFEFAwoUee3j/Q3hoAFJ0NXVP4UlX6e3jTJp7is=;
	b=ZRFPkZxeF7uMnOmPPL6EnDkakA0GBCca07gFndoThIegzX9qQlK8wV1u4szat9w29GRx
	 wK93pIyd3h2DFjbXU6YYmhnh49RPkiutGaeK+L5LVMrOHB27z7fouRJBBnM9XVbUSGigJ
	 LNCg45H5wY1ZHDn1SLyrjP92KBu8BSuYxWctrL2Agia6MVa+DnsVmRXl+oIKucCG8DVDi
	 wFAmJD/qFwN1H/97qVz/qX1jApqGpvK07xWV1B1MxbPlq4uoOPEST0PgoUBott8mDsgYZ
	 SPenS0RdyHIWvQV0GGmfhu09nZAZnmDP/L4U+4ZZGkD1d0r1v16OHQgIL829Mwyr98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fhBzJ/BI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0241606A31A;
	Tue, 22 Dec 2026 19:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhBzJ/BI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6DB11F000D9;
	Tue, 22 Dec 2026 19:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969304;
	bh=ishcxFEFAwoUee3j/Q3hoAFJ0NXVP4UlX6e3jTJp7is=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fhBzJ/BI+JlXL3FvV40znJiKWYRz12ESRlMIOVhUHGjDN/jd56N3kMMr/+0xxNRlK
	 uj52LqkNCqf3Lo6+UQlu9b63ezVZ73gY+yU4UGVzi5CXwqBh1R4yBBf4dONpalYSN+
	 7t0k5DZsUlS0I/60gFkszTqRSfoOGqiPZ6q1drNyqhOgcsjMsspYglrg1mX2OSQBnr
	 7O0O1b0tyHV950d1bV08m40YDhDw1xiXflws+Vs+pbUuqtONZRkF3xJPF7rn3zZVLT
	 n9Y/fOo6B3uXgVEBi+rG/ElKHzS+wzzYa6T976FsYWj7QcnXEzECBknukwbB7EVpaj
	 5OfxUMiQ4iQKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB6A3808236;
	Tue, 22 Dec 2026 19:55:04 +0000 (UTC)
Subject: Re: [GIT PULL] sound updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <87ld5oz362.wl-tiwai@suse.de>
References: <87ld5oz362.wl-tiwai@suse.de>
X-PR-Tracked-List-Id: <linux-sound.vger.kernel.org>
X-PR-Tracked-Message-Id: <87ld5oz362.wl-tiwai@suse.de>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.5-rc1
X-PR-Tracked-Commit-Id: e98de5351ed1f153c653cd434b09554201607764
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2c0b51faf1e2cdf6e01bed5dbb854edd020e55de
Message-Id: <179796930327.1166485.4179692562216542637.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:55:03 +0000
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

The pull request you sent on Thu, 17 Dec 2026 10:07:01 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2c0b51faf1e2cdf6e01bed5dbb854edd020e55de

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
