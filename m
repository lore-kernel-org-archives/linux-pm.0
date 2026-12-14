Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270833;
	b=2koVjkxOIIW/u4anF928rv7dWa9p6ZRne+Znc3GDDUSqp4iFsFrOJoLu/4Z6g3aoyn4a
	 RC5j7J8AsV2C5/TStKqBSBFFkY5hkUhDc3b3/o1AflZrRVoiqfQFJtB8DGyUzIAgBsWse
	 HLGG1ifGWip2S24tXyiTGUfLTHz5ymbe9qd5QPd1EHWb5vY996ixE04PiEfRYFT3MJ0a/
	 yWk+fUfqdVnFIx2BFVuq1xZlsiMawqyyd0TeVpiguO+AywPx5lo68tlkLN1nXtkCaAvHL
	 GEXdzt4+K5k6Lw8Gh9s6V1cosSjzLLYgzTGldTWlUCHSkW2RaXmLe8cmd0s08FG6+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270833;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h/D2QO0Fs7Y15o97lRo3PesozCibZjY2MWg/bGtbCcU=;
	b=napzPVrnbAx024AR2thMi1daVja8gKJyU0igk9mbWjNV151diPPCVTbSeFLa8NuFlR/Z
	 dIy2M77C7pASG3ziE3OwGR+y3+fZvWxoH0/lKY88DJCF8f0khS3zTb4Z/0XQqUL40uf8U
	 gdeh4f6VAXBn5cW8NnhLntx+wN+KFLbWryVOW8locxmm47cufScU9p+RBR9q5xO3jepMU
	 c1a13hFECmow1jTlssJ6ZKA2U6IHV00z06hhaRX/nKEgOJYel2magsUORSS/tdcIHmunk
	 jKyQjrU9bj3eCGkSNVmduWce7qau/XYjyFu9zIzF5cVI+cG59EJt0h7TwcQcOOOP9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PuyJENLz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d013jMyg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85E2606A33B
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 17:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85E2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PuyJENLz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d013jMyg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797270831;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=h/D2QO0Fs7Y15o97lRo3PesozCibZjY2MWg/bGtbCcU=;
	b=PuyJENLzyPVhbuloXjwYV1WAl2toU4L1FkeEEucu4xTICoH9y77F3sf4SxFm5hhgsBcs1M
	eVHMIF/IGrcskrAa0Xx6PZ3JJsIFmxlE6NnBY34KhaIb6855yW26Y3IaEUzlIHH8IcPF7y
	d7b6F+y1StWlyN0YYxZbAbCsCVcHRTE=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-299-WtVKrR_9OOKwMeLK39r06Q-1; Mon, 14 Dec 2026 17:53:50 +0000
X-MC-Unique: WtVKrR_9OOKwMeLK39r06Q-1
X-Mimecast-MFC-AGG-ID: WtVKrR_9OOKwMeLK39r06Q_1797270829
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so2701615f8f.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797270829; x=1797875629; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h/D2QO0Fs7Y15o97lRo3PesozCibZjY2MWg/bGtbCcU=;
        b=d013jMygHGHF+GwrLvzYExygmgLW4Bv3l+gEC17OSosxP6qeiNPXRxCXZuPpDWKdHU
         KDjBXN1fg7qm5GCwIfmDKXsuolAk/CfUZe9y9RiW/uHFTel/vdU/Mqe12iv3q7E68POF
         vcx6DlQvUuVnpAHd5NI8bIT0m8MzUlqaLR+bpFmRepg7rwjsfN3kT+pT7vt3fPWoBljH
         1ORld63fUVTz+tcAer0PQKI09af9YGpF2dA9x8WDGiQcOzsXoul9UHEzsYECuu5alm2r
         Eram1+jXsxObVUaUQWOP9n8mWR1KRh/RUnLsIigz1jzGn2OS+9qKNnohaEOl5Y/GEKxd
         b9+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270829; x=1797875629;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/D2QO0Fs7Y15o97lRo3PesozCibZjY2MWg/bGtbCcU=;
        b=FZSJfkgWEg7juTPOLvFNhJkibiz/2+y5pw8PQ7nZ6QgPNIQTiNoWXk1Oh7pmsfSJeF
         PwvJAgVboGbAkiBjzJXWknRTHmJgDNZzDnMoi50gIem+7CORMzlVGc4a674VxB4EfWZH
         UO/zupZKmRBaFBNLpGkxVdwrUnKaYbARzeEt0p+6vPcTHUt6V7uxtMh1R21dg8zBDoYz
         sVB5MWJDpMu5ngqHjDoYacc/vHzheyQfQqQGAcs+QA9ht9bI8a/sEf1afb0YWPK0N96l
         7n2RL+ZVW0LO/5dQnggsJMy15eMGvwG9Vs8u55RC0oQL0Glf2BVMSP/c48XKNDHhvsr/
         jkJg==
X-Forwarded-Encrypted: i=1; AL+hErElPBHHh0SC0VHXISKKvvqxLq6crQ2cX+5dWyphAlc6XKzbUOQY2ZLb2av/eWJFBZT7RXAJUsKD6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2P8mOQ6PXHJBzmaNsK6E3Pa1GJTaUbMX4R6Qq7azscys+4taG
	3ky2YvExjjHj/IRvL2cCUy2/wwZLT/HZrStH2H7V4dSTJ+3mNQxda5BM2Wp9Q5PcchkT52wdhrf
	jO97LaoDU8FjMj2NlBbIWst7XQjYKVNnglR0jeuS7K/iuVLEqrZV6sDSq48Gm
X-Gm-Gg: AZFdTZezXPBju7zc7nCbfyvyajqk7OpYtFuYejyQIkIgyhscUa4mPNVSQ7Q59ZH+CdC
	LJHOYkU/Yd0VCD++v5NhLaXyyGQW6xlAZcql53Ymi8dNLdnneVsAFLZKEor6ZGINA/BaTLz1A/E
	FcFRREp6xv74V689/lQsvwgfQQ57Bp8J012STm7LbZbvke15dpdgbNtb+WVKgz7hOqjF51jOjTN
	RdanKoyiBYI01Yn4fB9Vn48UNPPB0pJc6JK94fWfDkgXDlhUCENh++P7iF01+/D7A8DHWozmY12
	er/Gm+7WVoBaO9TQEVrXldhkBbjI5HTVNEbbK6+r4+QW47f5BmHNlQqPtF8rCqq9ofDXvPgDU+p
	qg73W0ak5Y8KTjUucdItcTbGEQhr//1jBVnbBsjedHw==
X-Received: by 2002:a05:6000:29d3:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4e760933f6cmr4259946f8f.8.1797270828555;
        Mon, 14 Dec 2026 09:53:48 -0800 (PST)
X-Received: by 2002:a05:6000:29d3:b0:4e7:6093:3f33 with SMTP id ffacd0b85a97d-4e760933f6cmr4259909f8f.8.1797270828067;
        Mon, 14 Dec 2026 09:53:48 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091c4sm12362806f8f.11.2026.12.14.09.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:53:47 -0800 (PST)
Date: Mon, 14 Dec 2026 12:53:42 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, linux-mm@kvack.org,
	Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Mel Gorman <mgorman@techsingularity.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
Message-ID: <20261214125230-mutt-send-email-mst@kernel.org>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
 <20261214062615-mutt-send-email-mst@kernel.org>
 <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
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
In-Reply-To: <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>

On Mon, Dec 14, 2026 at 03:10:16PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 12:27, Michael S. Tsirkin wrote:
> > On Tue, Dec 01, 2026 at 10:37:10AM +0100, David Hildenbrand (Arm) wrote:
> >> On 11/30/26 21:54, Michael S. Tsirkin wrote:
> >>>
> >>> Well there's presumably a point to reporting right?  Specifically, I'm
> >>> using it to free up host memory.  Currently, the host will not free this
> >>> memory, and it could.
> >>
> >> Hibernation in VMs is uncommon. Was this found by AI/code inspection or did
> >> someone run into an actual problem with this?
> > 
> > Inspection, from some code review. I think it's from sashiko, actually,
> > though I don't remember.
> 
> Okay, then there is no need to mess with this for now.
> 
> -- 
> Cheers,
> 
> David


Sorry what does for now mean? Users are unlikely to
discover the bug root cause, things are just a bit
slower for them. I'm not saying we need to
merge this urgently before the merge window, but I'd like
to see the fix in next.

-- 
MST
