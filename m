Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.209.10.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303736;
	b=2ZnUybOMaUtPmTo74BChTlyFgMsaaRSkkMqYGjTQQ5hqPTiZfth1xfdFWtdKZBYdvvJq
	 +WB3SJmWwNuKPG/hsUuBATuId/qY/S7Gi4C7qK+AARLY5t0Niz/v9QIuC6Flua3ej2lIA
	 kq1Zb4fzUuNS21daVH1blTFOqp4otkXvuuKEP8gNhpe/OqEStacVcbVWxhsnEOvdbaDIa
	 k5uM0nM3mQ89Yq10eQEMHRxWuPXed1cCdkWvD26YdHNUEJRnfGwYQ02hWHDc7AheipbrC
	 tgjuJbmI7CLmjFAugaKzrZ2HxJM9PQDdxs7hA8wXI3IsXgM9PXDS2Rn7IP1ujMxD17A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303736;
	h=DMARC-Filter:Received:x-libjamoibt:DKIM-Signature:X-Hornet-Cause:
	 X-Hornet-Score:X-Hornet-Verdict:X-CNFS-Analysis:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=V6/8ViA/J/xlLTNHjRGEGtfsqJIPZ61N6FI7ZY1f+2U=;
	b=VE0gXmrPDUo8/KQa1VLVnfGRpmqq/ly2L9A1d3JSWID3GfYRn0s2Al2zcP0hVMR8CEUU
	 MT8VMoS954VoZ5OSOm25LkzTI1jV0L3J399g7yZ5ixM2MpO0Z4IsGnymv1tSlj3n3MKFa
	 rsOqRcfbsrosb0bwRxBViDWFhG2JmDTai/leawA9xSS00zWcVMXDvXhGAAOfum/8soWGX
	 +50yydvaqlkfzdjWV0uk65bEcNU61o00Wa9KlY+d0bN+uNBFaFZfsGAvXTsEn7cJFSxd3
	 xUZreMR+9BFFJ7RXEBZLkLOO88GnTeytPvmtmeNORmNHmDUNMcd3eP2PhwF0SqMYZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virgilio.it;
	spf=pass smtp.mailfrom=virgilio.it;
	dkim=pass header.d=virgilio.it header.i=@virgilio.it header.a=rsa-sha256 header.s=s2017 header.b=S1EkdaTt;
	arc=none smtp.remote-ip=213.209.10.43
Received: from virgilio.it (smtp-43.italiaonline.it [213.209.10.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E53606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 16:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virgilio.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virgilio.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virgilio.it header.i=@virgilio.it header.a=rsa-sha256 header.s=s2017 header.b=S1EkdaTt
Received: from [192.168.1.102] ([151.38.43.117])
	by smtp-43.iol.local with ESMTPA
	id hUwpxUulqNIYQhUwpx86bd; Sat, 26 Dec 2026 17:48:48 +0100
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virgilio.it;
	s=s2017; t=1798303728;
	bh=V6/8ViA/J/xlLTNHjRGEGtfsqJIPZ61N6FI7ZY1f+2U=; h=To:From;
	b=S1EkdaTtwIWh2F5Z+9rKbgIA4XiKuZeAm4TP6oGR/cC2V9EU2FLPSTRSv8Ag8Xlba
	 g7XZl0G44mgK6qMIlds6oxjJgMJx6aj/Szi7XIr11UnHXG4IixIc5WSuene288C++Z
	 oJhauWkTJsJojT/YYsFFMb/YfPwgIAcgjiWpmF5dKEzgS9e4KFcsNRoyJnabcRaRlg
	 31YlQXD6oac/TGZevXFuLl2YwBhR2M2nEeambaAwUVVB1fGIzBBmMIcuXMhBs9lF5G
	 FOPkZdzeVQTph6zmxciWTdrtRfWED8+JHx5zMjRw2svpLFYgxvGIZjpjSoar7oBFuz
	 mWsveAjuhklkg==
X-Hornet-Cause: gggruggvucftvghtrhhoucdtuddrgeefjedrtddugdduheefledtucdltddurdegfeeirddtvddmucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecukffvtefnkfetqffpnffkpffgpdfqfgfvnecuuegrihhlohhuthemuceftddtnecunecujfgurhepkfffgggfvffhufgtgfesthejredttddvjeenucfhrhhomhephhhiuggrnhcuoehhihgurghnsghosehvihhrghhilhhiohdrihhtqeenucggtffrrghtthgvrhhnpeefhfehffdtfeejheekffetfeegueetfedvgfeghfdthefhgefhvdejtddtudeiheenucffohhmrghinheprhgvughhrghtrdgtohhmnecukfhppeduhedurdefkedrgeefrdduudejnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepudehuddrfeekrdegfedruddujedphhgvlhhopegludelvddrudeikedruddruddtvdgnpdhmrghilhhfrhhomhephhhiuggrnhgsohesvhhirhhgihhlihhordhithdpoffvtefjohhsthepshhmthhpqdegfedrihholhdrlhhotggrlhdpmhhouggvpehsmhhtphhouhhtpdhnsggprhgtphhtthhopedupdhgvghokffrpefkvfdprhgtphhtthhopehlihhnuhigqdhsohhunhgusehvghgvrhdrkhgvrhhnvghlrdhorhhg
X-Hornet-Score: 0
X-Hornet-Verdict: clean
X-CNFS-Analysis: v=2.4 cv=Ipsutr/g c=1 sm=1 tr=0 ts=6b2feff0 cx=a_exe
 a=EJ//w0sOCUHw3/ANxzi1jQ==:117 a=EJ//w0sOCUHw3/ANxzi1jQ==:17
 a=IkcTkHD0fZMA:10 a=20KFwNOVAAAA:8 a=dgSxgHjvwg3F7XI6GYwA:9 a=QEXdDO2ut3YA:10
Message-ID: <1758c492-52f2-4221-9033-3f6ca4421c18@virgilio.it>
Date: Sat, 26 Dec 2026 17:48:30 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-sound@vger.kernel.org
From: hidan <hidanbo@virgilio.it>
Subject: ALSA: hda/realtek: internal mic phase-inverted on Lenovo ideapad
 320-15IKB (needs INV_DMIC quirk)
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfNQomUyrO7lnWSfQMCAX7Fpn1VKcZTxlAhNdQdySAoHhFgjgZi+6icl0tSOqSMR1HAQ+TTXxVO7mH226kpLQBi77Qe/2SoRaqAPRC76i2IykNUT5tYEg
 swL4YUgbuS2vHJSgV4GKvY0xNxl0TLK99ZQXizfwbqjP/yj7LuuJG0ReXtgo039X+UQ+3CX5oM0ybwHx00B0C+vTy5kFHv7+f/M=

Good evening,

You can find all the info about this bug in: 
https://bugzilla.redhat.com/show_bug.cgi?id=2606669

Let me know if you need some more detail.

Thank you.

