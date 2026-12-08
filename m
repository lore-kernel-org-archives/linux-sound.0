Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760054;
	b=zb4hq2gg21nhAGwIblIYoO5XgLLobdo58gJgE4EJuQV+BjsKjvsRr0P+lp0VqWgj6rh9
	 XzYm+xPtdrU/a1mETR943741lMq9vtQxB/IBl5hOVxV5LR0tQ2eW6ynbZlX7k7lja+lha
	 OW1w9GNEtg9oMIZd5d9Nk5f8pspP+si+CzrxQKq3vfMdgS07M6HszFG+nOkOifCPJ0tsj
	 osK42SFT+6hnycwv8nfYkOLRM5x1SSAXwtOe94eqlg6PV8DeSqRLwt6YvcBgYJi7GEnhz
	 61YMNQlgmMDLag9z+k+iPCBr+f5ms00W5detcoN9VtLJ+a21KI5ew9OeKQCvQYI6Mbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YxLn5EcF+xLwc7DSZk5rbbvNwrkhmwAV0ZujSy2ns0k=;
	b=NwKLZi6Pwb5T3c08vAQHh06GQJeWevCzYvvdktywEwW1ewjIDkeic0oHAyNHZpc8coCi
	 hh58hPSZ+nOvJbzckF6s64LBkUJKPsCxUkf+Et/zmYdEptuvWVmz4mwnyncTf/tKJdsgZ
	 ZqQl6tV9+vOp5uLR40beANPhNB29MtOmMFtt9OBc9+QnUYKFXckrQAttMIz17O4DjZu3P
	 JF0hVYxLkwl0qWScTFQqQ0kq22T/gqvnMtyP5KyhMssw3LRveCMELDTxR8+r/gnMnXwPu
	 vpgb9cW0C9NYYQSv3/AB19/m/PXzCx0bQTKVKbj5E3mLlMlCdnOsTfRd8cHRKU19N5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMONc2Mo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E7A606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 20:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMONc2Mo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3831F0092B;
	Tue,  8 Dec 2026 20:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760053;
	bh=YxLn5EcF+xLwc7DSZk5rbbvNwrkhmwAV0ZujSy2ns0k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DMONc2Moa/ek9jFNvqFoa9zKu1MFbmHVy3ddv+kCJIzNAJSXDoqd7ebR7xan3lHVv
	 K+PsK9riJ3trrxWPbk0Pm5TeLKGDmSlLIE89VOIuJKvrLgBc2uYxM/F6JvcPaA8Fh3
	 u7WBuNjoyy/fD5s8rVsiNT+GVs2TDGnOfQ9p274F/QYzu8cYJe1yEKhNwfvpmZ9Y/8
	 yCa0q5LE307viVJhCMXTnnzJqX5cuuEbYLJZZpSjeki9GLonBQz3yH9fx2VLcjswPi
	 hHktGsVFz7b/CHiEhhO+9kZguW90o2iCnMfgs+CdrlI7nbb1zmArwRq3zrh1VJvL6+
	 oZkK5KLXK9Abw==
Message-ID: <sashiko-outbox-257376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/12] ALSA: pcm: oss: Serialize concurrent
 reads/writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208193623.58899-2-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
 <20261208193623.58899-2-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 20:00:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: pcm: oss: commit message falsely claims rwsem lock for
  buffer_lock
--

commit 64a3b2b08103b310aa6c1fc7ad421bea480ea39d
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Serialize concurrent reads/writes

This commit introduces runtime->oss.buffer_lock to serialize concurrent
OSS PCM reads, writes, and sync ioctls, replacing runtime->oss.rw_ref.

> The refcount runtime->oss.rw_ref is dropped and its check is replaced
> with the down_read_trylock() of the buffer_lock.  With read lock,
> multiple calls of lock_params() can still work, only exclusively with
> each other while it can get -EBUSY during buffer read/write.

[Severity: Low]
Is this paragraph left over from an earlier rw_semaphore version?

In the diff, runtime->oss.buffer_lock is a struct mutex and lock_params()
acquires it with mutex_trylock(), so concurrent lock_params() callers
return -EBUSY rather than sharing a read lock (as the following paragraph
notes).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193623.5889=
9-1-tiwai@suse.de?part=3D1
