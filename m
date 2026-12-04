Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408870;
	b=2w0Dh7BqF4bkn0rPsLi4CpJgDgoibB25GMDjUDO8qAUsqvgCE9Oc3lFvLa8R9ouPYJvQ
	 id5Ts5DNPLqXdMWvQqHeVtqKjeIvQxJI1xeOp90c3KeALjoY7LKWqgli+ddTaVQOrnCdi
	 BwCMVcXi1VZulqLu5rhFzDpJq8kDUTvyg8BlNkEnHS3mgtPpoK2EaxMNOiwWaqniniEzt
	 7U2EcX1pM3GwCeGkbIQ8Oiz7UyNqMGCJH92bLhv0oCESeTestvaRY7j5Gs463p2Ei+oau
	 lX/Pfg6K5wGjZgRmNGUj1TePFBa2x4N4Vc3dfs6xzHfMt2Bunc5V0WBlKHLauTWwZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408870;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=7P81m1RDYIEgEopuwic6Occxx5zL9Pu5s+TRU7zJfOA=;
	b=bxMnUIZRNa76Ygr4VLmchz/CLPdFXUBZs3Sb8cnVdokDW3Cn3JQo2Tv3LhzEojddryuA
	 J/SkTdSy8N6g5jm9As5huOsdTJJKkSiOU6/ixpopCleDAX3wGDL1W9ShOalIfOvTpIhcO
	 MNJHaCP1WhdmOwXxncOr019xYKnVA4S1Eq5p48mUh5qoAz8UPS0mC0B19PoUJLGG0rpO+
	 TXahLXkGTpDKWmkTmqrEzz6tlLDEjyLIDOhj4l0Y+EwY8/EqPvdNbx8iOllw/tGeXaySe
	 b4fI+h1lBDUXQnChfzUVwwYkO1hBH7afn5BX+blWN/QSr7k7pL1r+7H5MINqIyhz2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naNkH15N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70574606A32C;
	Fri,  4 Dec 2026 18:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naNkH15N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262531F00936;
	Fri,  4 Dec 2026 18:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408870;
	bh=7P81m1RDYIEgEopuwic6Occxx5zL9Pu5s+TRU7zJfOA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=naNkH15N1zBQCseWH5f5J0fB2lBtO/fp1NnyL6pbEzycQvZYalWpJ0PnB4zqF7iAo
	 ogk5opCYyDazkRuGWAaFGxEmPy4eBwnx94Eq892oO3JoVPso8CSDRdoMQekEyyeaj/
	 JUgwE+1tXrLh+74kcTebGKhjMJhRCQn11jftUDOVV2YHytdNsOuDt+3zfXSzQGT5I2
	 gXGyXwLcU/K88OXDkVkDdN+KlYQVFo1VDzNTsNAxR1arNRESDHNAidqD7yVMnqtBTU
	 wmtBJP2wyFIoxyI1prwlKls3RVKhGSZRooG+e4W3NZPM+MHjvPBs1NbfNIELtudNdr
	 2CIh25o8omy7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CBF33808236;
	Fri,  4 Dec 2026 18:27:50 +0000 (UTC)
Subject: Re: [GIT PULL] sound fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <877bhptcxd.wl-tiwai@suse.de>
References: <877bhptcxd.wl-tiwai@suse.de>
X-PR-Tracked-List-Id: <linux-sound.vger.kernel.org>
X-PR-Tracked-Message-Id: <877bhptcxd.wl-tiwai@suse.de>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.4-rc6
X-PR-Tracked-Commit-Id: 4ce2a02a314739cafb6c44433324c13f92060a7d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 47cee94623de673b71c27c69a23228c8eaaf6fe4
Message-Id: <179640886859.1800517.12507106677417694501.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 18:27:48 +0000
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

The pull request you sent on Fri, 04 Dec 2026 14:04:14 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git tags/sound-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/47cee94623de673b71c27c69a23228c8eaaf6fe4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
