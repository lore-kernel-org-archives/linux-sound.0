Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957638;
	b=Ejw2BmTDRkMTON3Zv4nnMMaySnrH6pPDrm94F65nSeqvPPv8VBBSeizf8ctDPnpySoDz
	 zgFbuoW4UAVp+d1JySV3tVu4HfHDF56R+pCSpC3ZpV6U6DloYaO1tzoqAaeXYa/NGbRzi
	 /tYNKqIhKx3EGDUkQZfkCRChehxflLLI+xIoDaV7pV3jJaJvlKWLbqCqZmRQZ8YFr+wRD
	 T1nF2foGXT1qorIhXdRw5kv2B/1QwTphm8lMw79ZoAKq8rpoEOG5z5RKCWy0Kzdpjl1IC
	 r9DPSa6IYwPhwuWbjFK3T+y7PIPWslRWALx4wZ9cFIsxI5aEGpLR37RQF1OHoPozrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957638;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XdXrZgZhCi6zOUoWAStB9B0T2PHeQ5UYDnea/QDu1Sg=;
	b=RIgU72EdOw9Ejc8DqDZAf0pOUnrMEWzIFgvbHbVjinT8gNB+bMVx16e8veSN+EDi1reO
	 KgdQ1k4j2o9+q8/inoBCAbfaiyJ9xF4htmU+ChexMrYcU5MZGpZBvCMABi4q4VVFS2F8E
	 sJiP8ImhVIk29pp+YI4CEi/7qsI6QlKx3HyQSlYPX2d3JnngGuLO86QEleMs/w91e/XQ/
	 HWm1D9JE4KsyHMW7TWq/ILylBWOuM1uG9qSCcn9ZLsxbRMqGxUd6V+V3SjOYSLv47eDLO
	 mOBvWAhHv88v3Ft3u1ODsIKDEDvJ98sL+jcKgX3TpiXNQoXq9IxHimlVUlwT9j0M0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WhdiQtTi;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1CC5606A31A;
	Fri, 11 Dec 2026 02:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WhdiQtTi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=XdXrZgZhCi6zOUoWAStB9
	B0T2PHeQ5UYDnea/QDu1Sg=; b=WhdiQtTie7nRw5nc+hew7j3uPcbvjXMVdLW04
	y8c8pxhgHIDGrCTkw3cIkIEudK97mbecmp9fw1ayarmjVOm6elgQY+QB788kkpuH
	BUrhm8RNir3+xPi8A27BiazZJ5BqLcoYw12OKlNzvjlBuIPriogqkxdpCAaZlAvf
	ux2bI4=
Received: from [127.0.1.1] (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDXTTK3ZRtrI0ZPAQ--.197S2;
	Fri, 11 Dec 2026 10:53:43 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461
 speaker amplifier driver
Date: Fri, 11 Dec 2026 10:53:43 +0800
Message-ID: <179695762304.3297925.17879816920864771428@mail.ustc.edu.cn>
In-Reply-To: <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn> <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
 <730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn> <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgDXTTK3ZRtrI0ZPAQ--.197S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jr1DJw1fXw4UJF45WFy7trb_yoW3Awc_u3
	4ktryUGws3GFZ5JrsxJr42vasrW34xGry7Wr4ku3s2gryUCryUZr9xKrsFy343Xay8JFWD
	Jwn7uw17Xa4Y9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbakYjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxU7dbbDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgA8sK

Playback regression: none on this board (SM8750 AudioReach, 7.4-rc6). Suspending and
reopening the speaker sink reproduces the window you describe - DAPM powered and the
PCM in PREPARED while the trigger has not run - and the amplifier stays fully powered
down through it, PWDN kept, because the work item gates the whole start on running,
which only the trigger sets. Both a cold start and playback through the running stream
complete with rc=0, and dmesg has no start failure, PLL lock failure or amplifier fault
for the whole boot. So the split point is equivalent here by construction: the lock
poll cannot run before the trigger. No incremental patch needed.

This reply was drafted with an AI assistant; the state sampling and the dmesg counts
above are from that device run.

