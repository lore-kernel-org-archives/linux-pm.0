Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028864;
	b=z7zp5pJHFCJMmNfLLeN0avUeNjNJ9SHuj5cGQprPHL6P5kNpbqiest1KBm8Nlu1z3B5Y
	 FZeK/yUEJEJnmC/aakpvyAGclAk2rpCRH3mDWQtmpfCZ4HA1iwB/4bIcvdxgPc1dZSz9w
	 NkKb7S2ljDQmVtf44jOmVrt6aJGb+Sd/CmdJwJX4TE3e/8UiW/kEd5YfIzK0Dfxtl/bof
	 gtp1EFDbdi+vn2qiGqw0Cp3L8E7rPSLuwfsrGM4awJnzlGtNlDfFK7+m1PC19pyIeo3YU
	 Ycd3olanBUPIVRGovfS5lNCrhQG2fPZSeFy7A8UJ7p5Qb0mPCHi3gOjC6YBXmDpT5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028864;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=kOwkR7Dsj0ExSE4c4jDbAl1ixKGdiFewKamEdSr3pv3a7GegDde0UPvO3uiOjPGQl7/H
	 TRNcPFxns6HFO9YaDjTk9xrD1iKPlblh0WTxgJ92JC1WYWsVgeGJjnuDCAtLolwUiLM1s
	 b6ZrshkEvDv1GrbzZvNuByskV+6MrE4Pei3Z+34WVWojMhcHKLcB6RoUpcC6oqy5ezB4T
	 tbaBp4faEiLwniIZiw9Jqq+SFuO8DG2X/cftbIAsgSZ1TklKRjxtHOUaZbOVeRaw38tYL
	 BXwQiBAq6THKWth7QIfOkUSK+M+cBSaLJlvsfuCa46OrWd/wZGcz/OkoYDPdw3hkzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB664606A333;
	Mon, 30 Nov 2026 08:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB664606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 44ECF68BFE; Mon, 30 Nov 2026 09:54:20 +0100 (CET)
Date: Mon, 30 Nov 2026 09:54:20 +0100
From: Christoph Hellwig <hch@lst.de>
To: Moritz Hiller <m.hiller@pc-heini.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: wait for MMIO to come back after resume from
 suspend
Message-ID: <20261130085420.GB11589@lst.de>
References: <598ee2b4-32aa-4ad3-99c7-db7f9a7e7736@pc-heini.de> <20261120180814.GB1810@lst.de> <20261127104637.219891-1-m.hiller@pc-heini.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127104637.219891-1-m.hiller@pc-heini.de>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
