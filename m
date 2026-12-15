Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370790;
	b=Nxp2ZMZbV5fo8FRmYO/YYdjiDawPvoriOTss/42qP2MVvEb86/7x54ob0V88Ae9d/TQu
	 +CekrmTz4cLEwldrhtkE/WFokAg+McKW+0rrx3BiGFgo5j/wJUxUpsUZ4+9d4SO1DKkaQ
	 1mP3jNUy+KNk03l9PSviYanvUDohHcQ1J4nN/lUxPWT561wOlg6p70e9OjMzM08CwOE0J
	 jsjtqct2tKDQXRqBru68FjNsOsO+uiWVw+BONmCmqJ99lFli8m10SG9cBPVtJjJhv9Zlb
	 ncI05R8UItOpyshy8FCQgBkJBRUVnrJa1Ok5tgBdHpwDNTQP7AIAr6wCbbLRYq5K7mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NF+0k45xSWxB/wQ0Hp+hLs1JvNRfqEFwKRscXA0dpxo=;
	b=zZ5/yKuTKmB6wgHGjKTyKV04h6oCj8YGyUo6RykTaZ8M58OEwwmQKV2mCUGRF28bmubK
	 Tvh/4C6C80vde5lL0aaKgUn7DCeQ8XIvEJMip75034PzYcY2P2UeESvSCaaE/O7o6vceY
	 UXZEnuzpKm6LkD1LYbY8QVBMEpgYkCt+nmqyYo0hCh9YwZnCi4l4+s5CGdY5BVc2Kut8Q
	 w8hzEOVqQVmuOE81pdPx3lPZIaVCLMibKVfLg2uo5MPOOQqGtrdtj4wQaNi6+aqOpRWr8
	 7vSKtW8C0RK2bA8Lk3I447GSmvuNGTaE+DsV8upJ4Hm2AcavjrU40i08nClapGyPQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8YfzHUA;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1258606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 21:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1258606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8YfzHUA
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1aea1b463so117421a12.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 13:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797370789; x=1797975589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NF+0k45xSWxB/wQ0Hp+hLs1JvNRfqEFwKRscXA0dpxo=;
        b=V8YfzHUALpUr6RCSzdRLHED4CUHe1Fl4hhmyf3BF615RWdtcwxWaIQIpeGxh7DNfOF
         TcKh25d9J7gRgNuxs54dGI/yLF2PzWWVl8HapD4RlxlipXoVhGm+xGRhPLVpzo+cI0Z0
         PQZyMRDXu+UPo38StBu5UkjhwGO2WTIx/kZNUkzlwTmSMwAE9PmXCAUlyrHpMQihJ4Jd
         LfEa50zQUJNdhtTyiLiQ+8eavRCCUvC4ye57rPn9030pAFpWm2JCZvL2as+tnx9vXrYu
         X6paO7m9T2sItNVfOl9S+BkGFmzjo6rN18+oW2EkL4h60mHqLrnOm8FCvkJo9grthJ0i
         ZiVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370789; x=1797975589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NF+0k45xSWxB/wQ0Hp+hLs1JvNRfqEFwKRscXA0dpxo=;
        b=kN++OWDuC30UMFbfN1ySo8oFpchmuvL0P98hiAfMFD+p10qWgnXtRE0j2JWa6LV38n
         2+JyR/qBRpaOFEtl6Q6vQYWfivKmQGQXDWPJiywxdxPUjEnn2aZ2Zzbia6/9SM5cTkK8
         Ci4cBs/dxdR0aEVAvZFMWXlGdex75k01ODAkB/K3G2F7ZOWugdzCGosERZWblthxZMQn
         oZlv/2p/b6QlXm1tit87r3qM9pYLBjGvyNXkw3hZf5aTnvn3ivjloqdHBFlZhfXE/zFA
         n7j0AA2wi5tTPPC9Iqd+0xh1w9HmSuAfNxoA0SmaGG/WbyMOKFsM4WEtywWJLothKXgS
         IuHw==
X-Gm-Message-State: AB4q+uFUGYLKv77e64MCxhZ0Sf/PVtFiTHK/Y7yUhLVG17pR9eWq8+rm
	uQDsOADdmDBpg6rYnW/3bhnh/8oIhulXTC4sO8DSSPMxd7jxb42ECqpu
X-Gm-Gg: AZFdTZersvMnuR7+gVUz+gm+V0ME1dvCyMWJsoUXHog7/bV6Nkh4whVBTKa+ierkJCm
	3vw4lAHB6VFMh4IOgvl7ElzusBU7w1XPXKGukU1ISRAmCcuwgRSiWsIHfWeCA4kxx1KWBUpP2ti
	n2rsxv4aejgUS93Be4Rg9gW8x3l+yDpPnE36mWoX32AEjCnKXC+ntDloLHOkmUx1cLA4lCwGUxB
	1RsHUsnZb5wfi2o/IlrXSHHH1onwQvQziD1vcDB1x6zYtTw5neYiISYd39fuVjebMRR4wT6w5VY
	a/z/m6e5omm40Mob3u3Tbqgh72AMaveeRxanVa5a6piN4OlbkgmjAgCIKuq1uA9J6pz8WW2Xg0r
	fG6BMxU54p3vmE27vMXzmxK8mkZBY1PljUJJ+E3DbZKivl9tNV1opWs/joH98zFGc4EeRkOKFuf
	VIhMIZmTIV5UtEI9k9O0dimm1RjHqTKgoLwNysP528Yy6cueoiGp7dAqyrDJ0Y6caHJmbYhJTr4
	lkSuSwNK4qCLIjOIzjCaKCEw5IFDGesKe+SkX7qAEgV+chb2nV+BGOQmVYTRLfazO//V3r446HH
	faIP3zf/Q9+EJTlCFJlly8iEkCWJoFMUfX2qAP+omRWZkcufWw508M1TQWTdzo5FXRA81Qr0s9C
	tNca16/i/gnzDiYAuP+a9v6wcEgPYPk4pqgc=
X-Received: by 2002:a17:90b:1dd1:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3b945e33bc3mr1184017a91.0.1797370788544;
        Tue, 15 Dec 2026 13:39:48 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aee70ebsm232371a91.3.2026.12.15.13.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:39:48 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org,
	Norbert Szetei <norbert@doyensec.com>
Subject: Re: [PATCH] ALSA: seq: Close a re-opened queue timer before freeing the queues
Date: Wed, 16 Dec 2026 06:39:31 +0900
Message-ID: <20261215213931.65818-2-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <878q1q4xy6.wl-tiwai@suse.de>
References: <20261215013716.46882-1-z2ad0nam@gmail.com> <878q1q4xy6.wl-tiwai@suse.de>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Takashi Iwai wrote:
> Hm, I don't get how it conflicts?  queue_list_clear() just clears the
> queue_list[] table.
>
> Or, you mean that the patch conflicts, then please rather create a
> patch for the latest sound.git tree.

Sorry, I worded that badly. I only meant that the moved line sits
right next to the new queue_list_clear() call, so a patch made on
for-linus did not apply to for-next as is. There is no real conflict
with queue_list_clear().

I have sent v2 on top of for-next, which moves snd_seq_timer_delete()
instead of closing the timer a second time.

Thanks,
Sanghyun Park
