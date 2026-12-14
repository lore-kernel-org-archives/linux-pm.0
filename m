Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247643;
	b=vSKx8h58Pc07jcuHbJFGjPFpk1tUxcCSnjtHNR8f/KbOOPObVYnCFugrqvis8DEy/uIB
	 UN4wNCCm4WgL6qLl32fsIL0WvlznNVnlaUwwbvkKTI3/MKp6SkXeiaB6wUnI+4lAZaH1P
	 nW9gc+nZEkvcpPUuP7Nmlm66W1eKX8PMGqem9rDrZxh0FYbLGfVZNYfRSuPYJE3UfrNeN
	 yX7ReQGwLTXOqj9jI+MgUYqXYMBhZGTyvalPLQIco4Q1yhoak/Jizfyx14FkKtbdh4Rd1
	 ZsvcBdYowrNX1DkAk3yfjjXegB7TlEIKWIvPwb45pm/hXAqGl46EZY9YdyPRgYJMDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247643;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=o1HV8WwshfPmfEMUdqMW731bxxKDFaBSDBAbWkB0hBA=;
	b=WFHGoGyZofnzpJyKpoljREDwRDHOW441XR9XcS5+t4V8FtaMVQmP0WL74KkmzSRPmmUP
	 /nnDQ19kXs3usNskFn6hxlg4wI4935ew/Xoox7Hjk1lvF+omM6qu3boHQFH6oxpk47dwA
	 UR0IVkL9piBy6EkZBpdOOJAAXmMalODTKX6Tpm4KwxLPPGFvGXYI4YBJxtWZ64mXTGooE
	 L/ZSmSqh//ZbADt5m52CyP27fmjpTDWayDqmkPwlPv494O2iuOKrO2/3VIFGI098G7NAn
	 b2XC8wqYbTWv52GjAELIYfEei2IR3rP2jorbYtuG13PnnoWNEyWVwT7wDXilS2tSQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nd4gGUJk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=f4eHmOQs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56443606A68A
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 11:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56443606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nd4gGUJk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=f4eHmOQs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797247643;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o1HV8WwshfPmfEMUdqMW731bxxKDFaBSDBAbWkB0hBA=;
	b=Nd4gGUJkcg7w/pY7KvCCEWkLHKQlDGYVOHylPGUeFUFa97mhpS0HsjpybM3kRnk2HsjUqT
	XTI5p+O9YdvsOgJ0qRNPPUj2Vtlcm9ptWTEUzzUu8TIHzJSV+QPR6bUE/Gf2+w6JkCKmFk
	57w/sdnVSfsWdPmnjYAMXCSRqbHVjsY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-148-SP-7TICFPWGVtMwzcZ3Hfw-1; Mon, 14 Dec 2026 11:27:18 +0000
X-MC-Unique: SP-7TICFPWGVtMwzcZ3Hfw-1
X-Mimecast-MFC-AGG-ID: SP-7TICFPWGVtMwzcZ3Hfw_1797247637
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e011829easo1922318f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 03:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797247637; x=1797852437; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o1HV8WwshfPmfEMUdqMW731bxxKDFaBSDBAbWkB0hBA=;
        b=f4eHmOQshWLxVp4bH24OeZMTYykoXMYFKIezpUcwf0i6nYqZ79l2zk7Qn3co8uDmZ0
         fBm/qCfXvX6lBaYTVB4qND/d9QPg+6VFthA3Zztiu0FFR9+m9j0ZJU+HZFOpjwOsXEG2
         oNUT8z7M1LpdylNVUHTgnltVhCGrih0PIdcRIaBYufQCCMipQ5KcG0u4gp+1q+E/vo/w
         KBvO2czuuSVXwafr7RKLyhY8dAvaOO1hWZagFiqKAjRcugfB3dNcMTo0goduUtX1bNns
         ur6UQd4v/mbdGJdwNwxfgiDDrnoJeqxTie5yH1P8WZkOZ8LIAb75PXJil+1x5troD//K
         s8Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247637; x=1797852437;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o1HV8WwshfPmfEMUdqMW731bxxKDFaBSDBAbWkB0hBA=;
        b=0NkUHrBkSiUhs8Yg9YvfnwgIgpYFBV8xhLqtpd8LoEZd958gdM2aloIuHb9KmvAH8r
         cnefaNa4EDMWFI3lNnLX+PuZ0rYPH0U04fR1x3e7iUzfU36+qFO6o/8PAqeQ6/joejDf
         kqw1eoqwwWY2ixaH44+lq5Fpbn/2pTMPw53BH56g++Yllsj4TmoGP7JlAhMV6rrpHj+g
         r6tCzpqJzvKEfgX+Iixbh8WaVt9LB0cD//ff4ptuItM7CQwa3CcZ9opDlPzIAzpAwMYh
         gsn0TK6nlyg5YI42zleHJeH9iqAWrerCmH3qEUoHkEgW3ZpZJ+rDvwSyss+JUQbEqaGY
         GFcg==
X-Forwarded-Encrypted: i=1; AL+hErFB7OjQT7ccYTiLm0jIddqvwB2yNU0W4vCRbsT6nYvA/rCKar5Px1EYGKeou2GgQKyiqYO974MCnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDCHIm67a7BIS+aaCMqFU9HF9qfCOgW1WW8wIR8JfuqtLw2/s2
	7/mHH/IPgTchzkQX5wu3Y7JpwM+wkjMEr/N/5luLbPWYSH0Lsa2s2Ox+9VJbohEAbG+8MRrjZLc
	m4eKnKzTNcTXpLRp36HMrrgq9F8kANoPxG3W+ACBWt7AlFXHD6hXG4zWFR6Ol
X-Gm-Gg: AZFdTZc/L2aZ4jARX4wpfsC9AMxKUiUoKdNlKbya3OSVqbYwBwFTAJXQzia4+/H462F
	sH+BXwQMW/J0+mbRYwDUy8No3bgD9ZE41a+Q+XO0pshXjv3F45brBig3XndrDxpABi1qZYSMiCa
	dFCSUuRziIiBES0gjfsnjz+WBJljy89OK48poy2vwQpLwEee/V/2+m/uT+JUqclOLyqd6X7coS1
	Qhc5ZXIKr1KzvBUuRhCXAzj8WJbLfhcGVWf9M+mfcyqVJ0jZ0DQW8HqzxVX6sMp2biwpK9DVVxa
	+pSCH3FrGgw5Q1rlT2xtzz5dUr3HfER2nQr5qOI/FKczDfs/2iqthJtsuv/Ur3A6v4tg/d3pmc4
	NZ/UhyitbA9dkQilTdGQSy0WhT862IAORQeCLfogPBQ==
X-Received: by 2002:a5d:5d0c:0:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4e55a8ce71amr9767439f8f.11.1797247637156;
        Mon, 14 Dec 2026 03:27:17 -0800 (PST)
X-Received: by 2002:a5d:5d0c:0:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4e55a8ce71amr9767352f8f.11.1797247636553;
        Mon, 14 Dec 2026 03:27:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9c235sm9558346f8f.33.2026.12.14.03.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:15 -0800 (PST)
Date: Mon, 14 Dec 2026 06:27:11 -0500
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
Message-ID: <20261214062615-mutt-send-email-mst@kernel.org>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>

On Tue, Dec 01, 2026 at 10:37:10AM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 21:54, Michael S. Tsirkin wrote:
> > On Mon, Nov 30, 2026 at 07:48:25PM +0100, Rafael J. Wysocki (Intel) wrote:
> >> On Mon, Nov 30, 2026 at 6:03 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >>>
> >>> Free buddy pages are excluded from the hibernation image, but the struct
> >>> page entries containing their PG_reported flags are saved.  If
> >>> PG_reported is set, then after resume, page reporting will never report
> >>> these pages. But this is wrong: the restore kernel may have written to
> >>> these free pages while loading the image.
> >>
> >> Why would that matter?
> >>
> >> The image kernel will still regard those pages as free, won't it?
> > 
> > Well there's presumably a point to reporting right?  Specifically, I'm
> > using it to free up host memory.  Currently, the host will not free this
> > memory, and it could.
> 
> Hibernation in VMs is uncommon. Was this found by AI/code inspection or did
> someone run into an actual problem with this?

Inspection, from some code review. I think it's from sashiko, actually,
though I don't remember.

> -- 
> Cheers,
> 
> David
