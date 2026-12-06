Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525324;
	b=Pjnf3xBWPLTL+qoZ2uqIJXDGcjBhY00JDSmllj6KUJObDr4f9TXX5ifZYbnlj02624QK
	 yGwwQ/dwifCABjw5WhuS9sDKTLWDCJcRqYUKHYKpFJZ0mrGsX8iGlwdiaQtMu34G5Ao3B
	 +y50sbsFUD40s9p+t/cMIyXtQ11ZYajAYeDz+iKE4QU3agKh4fyX/y0mr2thl8kOKD7Nh
	 J9GCouaPn7YO+eXwJstM1sa1ZQc7RpGSrvxb06WcvwNj/9pRfF1r43h+XySmwn0GeiLZM
	 ez2oxdGNoQztDpho+fsfUQPXjZl0fwfSDvr6Z/es6V00eoCs/1YN2pkQQBqgf2nsgPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
	b=IoZrWCn0oenfQEHCINiLPatmQPh3iRxkX+v+nGiShYQaSo07sPARfOZRefJEtgc4bxvf
	 5gO5C8COAkeV/u22EuHYjvg0pEgo8KSHd0uAqeIWe3t6THT8ZcSwgYzD1NfmoqvsIi3Pm
	 CbHnouyfIZ5DsqTvFOWKX8gYbYhZ68f5F6ulduer6TLBF3dLcMjdnfC6svtt95uXAnueL
	 GDJHLogxzuCE7nxD4Tm5SxgsonD0R2sEwyuL5XdvOANexX0YnMGf2rfHVhyvmBBfJSWTH
	 LBioCO6wmFruUBqUpUMr7DuqcvSxUHZHhpTnaGRIiYMnzkmDNxlGcfMS2myN7I2g5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8gAxMVi;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8C5606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 02:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8gAxMVi
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so1038796a12.1
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 18:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525323; x=1797130123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
        b=O8gAxMViVEWply6xdrzkN0VCzWevxMyAZNZXo4R1g+sme/g0wIYZtV/uUn+D/uVgmr
         dElCyzEvJoCSepJjwWagqDu9tHouWga/mNIPw3/8Dz4RsXw31LXEbAtccj+/LjJk06QR
         guleQHH6MSLJNfjCorbp4gu/+btnws7FsCk31KykngRToj9PH6liDQRYn+EqsuyvHn4e
         wY73m8MtZJrSSq8i2h8Q7y1GdK15RRiWzGSvfoGx/CWbPzLZRQlZZ8+QOoGWSUPhTfjq
         moZdzGuFh62s0dgM2ZcvKgl0H6yWuNj84aFy/oeTmNduR5End4xr+HvM64rQqChPUUsc
         gDYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525323; x=1797130123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
        b=25uZOSdGpGo2yKeI5lqvLVMx5JnXRNq8aZX6U0oe9QpFpOxgoXmuLogiixq0HTxyp1
         DWeUk4qN3xM4KrlxUZGW/BLBmEzwJXM2aBRPUthLDv0BsLgzulLNw6Ufo0QlaMfpRYbW
         PXBKVBLglSNNpcvBGtqhIxK37dVPa1ZYYu3AIkq+twYGbeXo6kIC5j96hj/7nDuRqGco
         i/IjSehaqeHP/PD4xRI431fz9mqaPqMLadFXvlzQy0Mjvh6+TWnLJNtnfEjJUcLngrtu
         1y/mDwiGrOVaU5iGje2zUHuW7BuI4hM0i3MPEz8wxvc38gLXYNSuJpD4EYKWEbhj7+Jb
         VrGg==
X-Forwarded-Encrypted: i=1; AL+hErHKoYWuEpvBB8J99+mKRv7NIV9bbn1cB6kNY+4YnJjRISS6JVkYvvwP5J3i/1euJ0I41x2Y5K8HQAvxCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/WRC7pbQetQbOn3UwLrkOqcGtLAxNrt2qjwpXzIYefLdgsZiu9
	fMAovz8gYxOPyMa/hohBwGtwbLtXwdjt5iVZXzbMD4n2o6tyiuhk40ji
X-Gm-Gg: AZFdTZcSg++SpsgYQ+vq/aw0z/8m7bqoKEF12CAN6n1Ggp2TJDlYyuVcdkrwsrKKx52
	DDJ/QT+fpUjmhgv9gTrRMAYVARUlUi3nMQS2t/0XySKSGD/bl689Di3eW/ddUld09gBBJCvLn48
	hrNll+iraOpQIrvaCdDeP5NqjCeBfOWaL5sLwV/M/tOYcNGNG0uVr9mkKqGPdzoRzJftzq4ylbc
	6CucIvoFSp0EXIIQd/niSyZzLwG/uUDJy3cf1g4I2p6qpZoTYqXcv9ajJMygLtOVP1xnjvSaQh2
	E2laKjY86G+Br1u7D5qg2fwm2G4EADW+orT8Acqo4MciQHKaVkCcXsVrH4PucsrC6ybV8BSvFUl
	5WUqznnjk1SHDNmT3tCWQespoOVTMWcx4S5Vbf5Wo8owjf3VbjqUFSAf7SsA9fg3tNTPGBLd8ME
	6cxxYqM15ZqGh/ZQUpBKWbLox9POTczx05WFAp/2+XOcP22ws761cW5zHzpaRpwYDFS7ZUr5qi5
	5s+8mMu69HUEm4eCrxWBGK3MOUuum91qnXGo1EvFSWXW7j31Lp8SNGwfio2A7Toinohf2jJzamr
	QVlSGHoP8TXiVwomz+pkQNmnK2XOksccrKvDMiPj4szCjtbCNR/qaFFbh6mfBAjZsjHH1OnweID
	mOw==
X-Received: by 2002:a05:6a21:687:b0:3f8:87a0:9267 with SMTP id adf61e73a8af0-41562323f9amr6720550637.62.1796525322825;
        Sat, 05 Dec 2026 18:48:42 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:41 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 0/2] component: fix match add failure handling
Date: Sun,  6 Dec 2026 10:48:31 +0800
Message-ID: <20261206024833.37825-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi,

v2 fixed component_match_add_release() allocation failures in individual
ASoC codec helpers. Review pointed out that the underlying problem is in
the component helper: component_match_add_release() has a void interface,
so callers that pass owned data through wrappers such as
drm_of_component_match_add() cannot reliably drop it on failure. The same
error state can later be passed to component_master_add_with_match(),
which dereferences match->num.

This v3 moves the match-data cleanup and ERR_PTR handling into the
component core. The wcd938x us/euro mux cleanup that was previously
bundled with the match allocation fix is kept as a separate patch with
its own Fixes tag.

Changes since v2:
- Replace the per-codec match allocation checks with one component core
  fix.
- Split the wcd938x mux cleanup into a separate patch.
- Route wcd938x_populate_dt_data() failures through mux deselect as well.

v2: https://lore.kernel.org/r/20261204125837.81419-1-zhiqizhangg@gmail.com

Zhiqi Zhang (2):
  component: release match data on add failure
  ASoC: codecs: wcd938x: deselect mux on probe failures

 drivers/base/component.c   | 17 ++++++++++++++++-
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 2 files changed, 33 insertions(+), 8 deletions(-)

-- 
2.54.0 (Apple Git-157)

