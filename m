Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793919;
	b=aYGxptwMR88bLvoxjBT5RLB47we8xFZCCxGA6w5LHhJKGCwe83eu0A8ld4rFrlo5GSPJ
	 aYgr4vivb0y9jgXS6TjYwUZGvNQ0JJsG2sAsnxd3Hu+4F/flutf05e1OYu09CXBsSa7AV
	 aVVNnyklJbZ+fnRn8mL+/d7MEfH0T0hDFEonQJN4J+L6Iq31En2rGqdc0nffRV3Y28bDh
	 xbQh9haCQNr2SJIxzs+oDCUKeG2goWy45RbU/ZGYL+lbvjhv/SLfo6yjXbz104+dcYwbE
	 pbMe2Eije3oYCwAJPBVj64jyjQRe5V8XkBfW3KKwPn6MwfueyH+c4b6EYzDqew5pU7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793919;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Virus-Scanned:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Feedback-ID:X-SES-Outgoing;
	bh=EUktq6cOSB1bOBAxcOqPsWsRnjR540qF7sSlbWGTvnI=;
	b=SH/x0OeOymBmDw+oqtbY3kBjJG1svK66f+6SMLS2H1E2bGC4XvJqg/5+GmGUQd4lrNr2
	 UAZDLYWKVmlJZQKVl+5K8n4FOeCQdo91hJBtFt1fwI8YwY+FZU21Xf2tSZxOWwzRWH+R+
	 Pxyh3/X6GjKvTAyfYVor8iK1+IruWUj5tZXeMZmOC9mIPOVYwHkIqVBIQwaD7rGuhFtEY
	 ETWhhM3xVQPLptLLzQo6kjuTbcw0mUUQe0zQ88TyFcqKmyGg6IPK6eTVcsyOqF27lmD+/
	 Vsc+ZM1/n+fhzDuPpDqxoldSbhZ54NStf8wVmNFqakw49PZJ9YGrJz9Q0pII+f56dAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retsim.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=d6HKtT+M;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=lU897yAt;
	arc=none smtp.remote-ip=54.240.27.123
Received: from a27-123.smtp-out.us-west-2.amazonses.com (a27-123.smtp-out.us-west-2.amazonses.com [54.240.27.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AADA606A687;
	Fri,  1 Jan 2027 08:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AADA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retsim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=d6HKtT+M;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=lU897yAt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798793918;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EUktq6cOSB1bOBAxcOqPsWsRnjR540qF7sSlbWGTvnI=;
	b=d6HKtT+MrE+aZa/mXw8Ph6twc0fml0N7JK6Gf3pgLsuHR7U8mQ8+bWCkvVpG/M9i
	Ao6xFHSjulOjGQ/JpRnhoBQ/A/6BkPr6e/je0BS092QHpe6VfKKRPIXk25CRBFtRbCp
	sxldfdgXFlqUgx2o/f6xFdB3EPg+sdHwpAlh6mwE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798793918;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=EUktq6cOSB1bOBAxcOqPsWsRnjR540qF7sSlbWGTvnI=;
	b=lU897yAtuqvRjc/jizFrjgX2k77pLXKSb3as3BGOwBpHemKosWnioCpIydnFAwf9
	kxtbLrLA6vczzBqXVAI8LUpLuRwajdrldFkO2Z0HuD+aoVU0HHSVa5O0BhlzB3CWAZX
	yUDeyQXSSjb+cCBWoDQoSXg62tLso2QCIV1aXClQ=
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
Subject: Re: [PATCH 2/2] ASoC: mediatek: mt8196: Turn off the AFE in system sleep
Date: Fri, 1 Jan 2027 08:58:38 +0000
Message-ID: <010101a2d078f8f1-9fd19cd0-66ba-4ea5-a866-ddcb7f4aa367-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <sashiko-outbox-294548@kernel.org>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com> <20270101-upstream-mt8196-afe-v1-2-77616eb9d3d5@retsim.com> <sashiko-outbox-294548@kernel.org>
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
X-SES-Outgoing: 2027.01.01-54.240.27.123

On Fri, 01 Jan 2027 07:40:12 +0000, sashiko-bot@kernel.org wrote:
> Can mtk_afe_suspend() and mtk_afe_resume() race with runtime PM here?

Yes. I can't hit it normally on my MT8196 Chromebook, but it does happen
if I use a test module to leave the AFE on with no stream open, and hold
up the card's resume work for 500 ms. The clocks are disabled twice, and
the next time the Chromebook sleeps with a stream open the AFE stays on,
because afe->suspended is still set.

In v2 I'll hold a runtime PM reference from mtk_afe_suspend() to
mtk_afe_resume(). I tried that, and it passes the same test.
mtk_afe_suspend() will also do nothing unless the AFE is active, which
should cover the race on the suspend side, but I haven't tested that
one.

I don't think the race can happen the way it's described here though, by
closing a stream within pmdown_time. The in-tree cards that use these
helpers only have DPCM links, and those send the stop event as soon as
the stream is closed. I tried it with a headphone link that has the
default 5 second pmdown_time, and the AFE was off as soon as I closed
the stream.

> Does a failed mtk_afe_resume() cause an unbalanced clk_disable_unprepare() on
> the APLL clocks?

Yes, those are the APLL warnings I mentioned in the cover letter. From
reading the code, it isn't specific to system sleep. The same thing
would happen whenever mtk_apll_event() fails to turn the APLL on, so
I'll leave it out of this series.

> Could a failed mtk_afe_resume() leak MT8196_POWER_DOMAIN_AUDIO in the
> powered-on state?

Only if nothing is playing or recording, and then only until the AFE is
next used. Otherwise DAPM tries to resume the AFE again straight away,
and if that fails too, genpd_runtime_resume() turns the domain off. With
a stream playing, I made the resume fail just once, and then every time
in another sleep. The domain was off after the stream was gone in both
cases.

I don't think it's worth handling when nothing is playing or recording,
since the resume has already failed by then.

I'll wait for other feedback before I send v2.

Thanks,
Lewis
