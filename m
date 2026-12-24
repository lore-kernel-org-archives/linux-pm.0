Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107106;
	b=li6RtUPeHkco2+cQ/8rJzUxU/q6XL1u0ZJJDmWY3YydFHeupckRqN1UF8krURgedqumT
	 WEicIguG1jcGz+5+RQAM18C10UQFbDSsu4AMeMSBMWW5K9A0eb8eJz6AgjJVRAn/JgwB1
	 04IDfx3qsv5bkuZwMFDvYbh++6FUzLKs0S1qy3bz6W49BHH82n43IBdJrGlWT1wPR8QWr
	 zMu2i4nXWedSwsDuaRRhcCM45HBfWElD0J6TH4nmFEyevfyuTvqVY68rVUx2sNkIi5T4O
	 UCmZ7KMhEg0koeVlZexYNihwYtfCZnUJIklhHVNjEvEsz34Ya+P7suvM1uBbbpUEerA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107106;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BKOU8DkggawbawKBIG7GfYwzC2YEI5ZtSJqPbLk02M0=;
	b=nl/jfDVWhPaPafSgjoZFJNjnSzrb5/b7+bOOTPHCQLw/KyxcsD9JN6dU4J3V+VPiwNyq
	 4cVRPA9LjFf0rUrq2yQd0xZiJLMtR1suzCcFjkeR/3AdyPySkUDP6dK1OMV9Wjd5CC5bS
	 /liSg/lJ3jZXq+ToH3/RfsHvLikGHSKwE35rE8Eov3LllOQ683x5lhqKrNyHOgYRehUBP
	 4leNmk6NtGOuWoBNuV+tqafsm4OdG/DlIq0RB2vV/BqMP6EplwKaPfACGSDi5flhMf2S2
	 BbloMv7p7m2xpSmndu1quf8RlPlYPcHghwwTRCMhexWAy4izwr2II9CwWRCzQ0q973A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf9pXBSd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C827D606A31A;
	Thu, 24 Dec 2026 10:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf9pXBSd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B72E1F000D9;
	Thu, 24 Dec 2026 10:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107106;
	bh=BKOU8DkggawbawKBIG7GfYwzC2YEI5ZtSJqPbLk02M0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lf9pXBSdmLAwhPd2lvKk58dCLRMzORvYPgiXziTXBugJIWhxBwD3uELdfaIXw21Sa
	 Sdmjv4RL78A2/htmg8Ju1RPCVskeb3G4R7NFpVVe6Nb2N1fDwW4meIBA8kbFi1G6z4
	 h8oZN6jzqX5N/ZxmImLT1/rsRnjhBkXHqQK6Vu5nbLhsphewawDWbIcGRbEpfXA0rM
	 FeRSzHB+lVQ/H62NHm/izSXTHBdhDT3OqqNXr/Z1tZNzqR4v9/oscV9/50JKKc4SWs
	 sS8E6cNoLtkUeng/g+Z0G04VjQqaTDXlS83/eRfXSNoVqAq2uUV/Pw4gukfdc4rJAs
	 a5DWW2Vsvu6nQ==
Date: Thu, 24 Dec 2026 11:11:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	daniel.baluta@nxp.com
Subject: Re: [PATCH] dt-bindings: thermal: marvell,kirkwood-thermal: Convert
 to DT schema
Message-ID: <20261224-dexterous-romantic-baboon-25e9bb@quoll>
References: <20261221163640.15639-1-tanaselorena3@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221163640.15639-1-tanaselorena3@gmail.com>

On Mon, Dec 21, 2026 at 06:36:40PM +0200, Lorena Tanase wrote:
> Convert the Marvell Kirkwood thermal sensor binding from txt to
> DT schema. Also fix the SoC's name typo (88F8262 -> 88F6282).
> 
> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
> ---
>  .../bindings/thermal/kirkwood-thermal.txt     | 15 ---------
>  .../thermal/marvell,kirkwood-thermal.yaml     | 33 +++++++++++++++++++

This duplicates existing work.

Best regards,
Krzysztof

