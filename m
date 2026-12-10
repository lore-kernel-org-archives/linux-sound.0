Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929440;
	b=xKkRmL0eKfBAiQs3tbEFs3I++jVi+N5TwJ4yfzKgBCQjhJhh9aleMkgbaNR5lOCUaQxS
	 OUimHG9Y0QhISHzKNGhRbZsRFojmD7JWeCVkrNeVbxByFngA8BlXrZcY8MqUQVnc2UJ1w
	 GlkUpJ03+LTyqf3vG7zVWxIakt+ufMQ5v/HcwJhlchHcbwdOAwf90tPwkYAWjaA7Sq8Ts
	 cztqx/zozKOk8Ogun9b2GwaFcpJ6lH8yxE/Gm/Abk4gHc67lAvKTlneTlH/NpQxa74ox/
	 KkWXTnkBWUCckHhBNFXQj3Bfjv/W5LR85TOD0vCN3bQUFYEewJa+lUnntd4s3pJMZ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929440;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DiF7NFGHIztKbc71fQsc4PQkrxDX/eoDPmcx/21YBZU=;
	b=SVPvttkCdl8thzyR7akk3aM1Da3CDPPgzupJCEpNInb6GPoCxoL5YPTrt+WfLUpwR5BY
	 rnyHIVY+QFk7cqe6M6Q0CdUdEuvOQbKLA/nqkXi3DIl+npOTU05B6Ppr4As+U2l+42Py1
	 nkUDpk+y4nGX/PjgHkrMA7f7pG2Q83Pmi+hWv/5pAS+6GB3eEPcJsgoZtd4prEgnalyIJ
	 PvfRekx8lj4O7+wEfrg+kYweLeeGksL+e04CWCnCudIaAkCHPwgQkFf5r5Z4N+tlfFWtM
	 Coj0audWeE/AUwIZV4EYPtPGd075l27hKpKduVINFL6fPmDU3CYZPy/VRH1/brMMDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljJUojoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54CA606A338;
	Thu, 10 Dec 2026 19:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljJUojoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728EA1F0092B;
	Thu, 10 Dec 2026 19:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929440;
	bh=DiF7NFGHIztKbc71fQsc4PQkrxDX/eoDPmcx/21YBZU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ljJUojohYazBQeii484l9rwnlowTrz8yper04e2kwsej33dfxDK0zhPsTEBzZtwDV
	 yTpMp6bmwqXEQLuCgXSdSBmqpTNkBqDMOxdwg5V6zIOUKkmioPafsENVamy99HX8W+
	 hccFUoPsdtZaiggGeb9dO7JqoiDjsd80dWk6ERotRxOdWcE+ITCRo0+DTMECq7qs9C
	 ZLkVH3R8KWe3frc5YB3wAQBerTrGDM4VrbjthGyOLnAmgwyl/zsLU7Fc3O5oXSbb0l
	 DnwTuCY7Wc9QGF6//v9+2RYZztHAaNiicLr9RAYvcMT77CL45ABE7KhKY+yMlv0ZcP
	 Rbp2nR+4qKkZg==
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
Subject: Re: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0
 dBFS
From: Mark Brown <broonie@kernel.org>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 broonie@kernel.org, ckeepax@opensource.cirrus.com, lgirdwood@gmail.com, 
 perex@perex.cz, tiwai@suse.com, cezary.rojewski@intel.com, 
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev, 
 baojun.xu@ti.com, shenghao-ding@ti.com, sandeepk@ti.com, v-hampiholi@ti.com
In-Reply-To: <20261210073311.3628-1-niranjan.hy@ti.com>
References: <20261210073311.3628-1-niranjan.hy@ti.com>
Date: Thu, 10 Dec 2026 19:03:55 +0000
Message-Id: <179692943508.176092.3930249947870449306.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=310; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7svaT6tpTepNKZQNPHl5lpe5cgnbh6n/kfvktuF379k=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlvs9mmrfzimzW7X1nHlSWPJ0v3hE+/1BVyVHjF8XGh
 3+q5KyY0lHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJaIUz/PeXCznKZPmHjffI
 rKW367/yV/pryVe+1fryX+TUDZNrmpoM/yN7sgWeb+68/epr5JfUuwqrdi/ZJZlRvo3vrtlDo5d
 TN/IAAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

>   tac5xx2 driver exposes the max speaker volume to 6dBFS
> via mixer control "tac<partid> Speaker Volume".
> Cap the max volume to 0dB to avoid clipping issues.

Sashiko suggests you need a change in q78_write() to actually enforce
this, that looks valid to me.

-- 
Mark Brown <broonie@kernel.org>
