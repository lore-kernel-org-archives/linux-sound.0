Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793914;
	b=vrq1XQfJILHRljIA2LjXMZ1Hs6gOkK+pNTwNXEUWSthEc517Tj2/lYMjfrWyFBtKodKX
	 bRSzDJ1LnM6SuYyqXfCgo0pGdF9MCkmS/sSyxHFAjF+7YJd+t7pwxRXZJPLs/29E8Zmbu
	 K84VJX+jjwp+jMR9NaWjSrZgpEF+qdA54mgoPB+GF17w9TAH1yFSqDj1LN9tCkmxQrBic
	 oK3jnEzfwpvx6VfyOPu2K1rtiPgrHEyBOycTxY56vwIcVIjVFwr1lzQ0iB8kwsw00pvJm
	 OXNJUHVD4UVL7NDDFlrwUoyben4zwtXV2rYrjyPd4WOh+lW7cffxqOHZ43agwuyyq2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793914;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Virus-Scanned:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Feedback-ID:X-SES-Outgoing;
	bh=FsdYNh6pi/1hEuYBsB/cuFyoa4CE0R/zzfoRa2N3QQ4=;
	b=5ni8j4K6jvHhI+YDz8K5CQwvD4lKqKwCPGVgt1Y84jb2TXa96YnqlZmiNpQVxQa+OeH6
	 IJ4HMz/SCOzmPvBvGTuzNWCvVEodZuajtOQUnRWz6vLq6roDN8mEOGl1zIveV5yRsnDza
	 wbTQloM4D5cjUkMaj5uoD3luYtusVVodFbJvGyu7OL+ZuDQbwPvSBsSE6H7Fi30uSSP9r
	 ziQEiqwrm3RjxDJVbNymtGi93WQFttL+HQQSsJcefnwbZcsy6pBzXZKbfCu4rsjtOw/M7
	 dVEoFkIYlsNFWV3QgPSBAUQMDK2sBTndjLjGdqdDWqpuwENpulj628d3qAKhlV/QN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retsim.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=HJcgpGmf;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=nHFscEok;
	arc=none smtp.remote-ip=54.240.27.34
Received: from a27-34.smtp-out.us-west-2.amazonses.com (a27-34.smtp-out.us-west-2.amazonses.com [54.240.27.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA773606A683;
	Fri,  1 Jan 2027 08:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA773606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retsim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=HJcgpGmf;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=nHFscEok
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798793913;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FsdYNh6pi/1hEuYBsB/cuFyoa4CE0R/zzfoRa2N3QQ4=;
	b=HJcgpGmfrVaYoeBo/qLaNJaw8ZLPvBq7cummfw1VV+gCNpZLHRyEo5z9LRM+ja/m
	mBxNxLjqB89Vw9h0WeWJr0IBPGv/NYx8dOcawDM/TjVSxOAzWiRQIDSxmf6+EEgWN7P
	9IIYDLLFNTATZGy3MgjkQ9YUqFKtbX6vwNTUZZuA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798793913;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=FsdYNh6pi/1hEuYBsB/cuFyoa4CE0R/zzfoRa2N3QQ4=;
	b=nHFscEok1FOcKACE5oe7f0ZNToGZ2Dq6zGHA6cTYpbFcc3iGHxw6aSDB5RQUBRou
	VBtpDlu0qBmji3HhSGhEM9/dw4jQmg40GVl23vJY+WMbR6SW5X3fTpAJ1TjYRthl2N/
	4HfBI5jrygOe0uktzwVT72UebWHYgvDbhSycw7A8=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lewis Lakerink <lewis@retsim.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Darren Ye <darren.ye@mediatek.com>, 
	Cyril Chao <Cyril.Chao@mediatek.com>, 
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/2] ASoC: mediatek: common: Handle a failed resume in mtk_afe_resume()
Date: Fri, 1 Jan 2027 08:58:33 +0000
Message-ID: <010101a2d078e29d-28ac24e9-dc09-4463-91a9-fbec3bcbf2a0-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <sashiko-outbox-294549@kernel.org>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com> <20270101-upstream-mt8196-afe-v1-1-77616eb9d3d5@retsim.com> <sashiko-outbox-294549@kernel.org>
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
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.34

On Fri, 01 Jan 2027 07:40:32 +0000, sashiko-bot@kernel.org wrote:
> Does calling pm_runtime_set_suspended() here leak the generic PM domain
> on drivers attached to a genpd, such as mt8173-afe-pcm?

From reading the code, only if nothing is playing or recording, and then
only until the AFE is next used. There's more on that in my reply to
patch 2.

> Can toggling pm_runtime_disable() and pm_runtime_enable() here race with
> a concurrent snd_pcm_open() on another stream?

In theory, but only around the moment the resume fails. Without this
patch runtime PM thinks the AFE is on until every stream is closed, so
any stream opened in that time is left with the AFE off too.

pm_runtime_set_suspended() needs runtime PM to be disabled, so I'll
leave it as it is.

Thanks,
Lewis
