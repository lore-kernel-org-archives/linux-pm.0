Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768585;
	b=jDnktBT0SzK1C4tGJo71RktLW+DoQWPguvQfghwSxhRXyqCdTO28Qrj9v6Z3s2H0mjkJ
	 Z2CqIokIVhw+5YS7snsGPh7SpF8zFGAw5x2kgettXYzaoxxLVlbB2kspPXkAa6i3J2YWA
	 f+Ia4Bbcm0FyOE4Lwd7BQJZ0mlD4l8TjDDiqcTp/NpG4FJoMOGR1z8Xkn+tlDPngOZ7Io
	 zHd7Cfs07v3FBvCPxhPRQz8dbmNOyjxsJ2lz4xaMOI6xy0T9z8zpaiP0LI/oxzlhCW0wi
	 7CB8djfPyGY8bu5oSEoMHxMb7NWjY+l0A+XsaRZSkIZdGFnjRG91Rqpdb1nYOOA+eew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768585;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=5WhG/OuqZKO4DN4/hXFQq0W3W9I8v4OpZuY2azbtnos=;
	b=pH7TWrqbY03U1fVNjTM4e1sxxRrLp/2EedvjA+1ntiVaHSW9hxVfNvuklGw3d1+K15iC
	 YyKaGfHpp2OXXNMpcgE6jFdE2VSqyb9nLU0452Sl3DouRYWWnGywU1Rvya8DzFcZOzN/O
	 tH1FJTrpuLcyG232FJdldj2xrmnZWe+02FEvDcgFLwKf2GLy0n2lQXh4h1rEXe3TISYHx
	 KrC7zoEi0hrVraJ9UrrydLmdylOLBQKwCyl5OfYQ4hEKp+afW3LzHpcY3uPvViYSqkVgr
	 S4AHEp5jSzjy1SluqjsGTIdb+JaBg3fU5UtaHMGRzAYkQ5YD6j+OJUKnllfV26G7BfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=SVIdBZdA;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F1A606A335;
	Sun, 20 Dec 2026 12:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F1A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=SVIdBZdA
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0F691D87D4F;
	Sun, 20 Dec 2026 13:09:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797768583; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=5WhG/OuqZKO4DN4/hXFQq0W3W9I8v4OpZuY2azbtnos=;
	b=SVIdBZdAw2g0VuALsJCqpdwFDufX3DlJHQYX5X/M4jAKyGBavW+idE4Fis+2HMiEoNah66
	B415rlxKFOS5Z9KFZ9He8GOFWoYaFbivb3ms60fQE56xCyhaQky1QTkS7FOoeAPP7lgqEU
	6fPeEucw8O83NiFN9pxtDDr6ZTiXwzJMhobKKrsb3c+135DyJeu5hNFFuhZsPdrts0l3VX
	lXAAr54v3fZuvlhIy8BlqpQ71HmuYYY1TuwE94STgBvLy9nrfoZuk4YrtuHLn/Of0ivCGu
	jaaIHdgL1h2AKfr4xU0lXqKiXBHRmR/YmRKr2OCVT+EMI5wDT6jNIQXAAq7wRA==
From: Michael Auer <mick@yoxcu.de>
To: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] power: supply: bq27xxx: retry a failed register read once
Date: Sun, 20 Dec 2026 13:09:38 +0100
Message-ID: <20261220120940.2488152-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261122201650.1155371-1-mick@yoxcu.de>
References: <20261121204137.848173-1-mick@yoxcu.de> <20261121204137.848173-3-mick@yoxcu.de> <20261122120341.runjq4rjjgvob5y6@pali> <20261122201650.1155371-1-mick@yoxcu.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Pali,

Gentle ping on the question in my last mail: for v2, would you prefer a
delay before the update queued at resume, the retry, or both?

I logged the retry on the phone over 707 resumes and it did not fire
once, so I still cannot say how long the gauge needs after resume.

Thanks,
Michael
